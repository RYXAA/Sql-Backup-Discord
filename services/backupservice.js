const fs = require('fs');
const path = require('path');
const archiver = require('archiver');

const cron = require('node-cron');
const mysqldump = require('mysqldump');

const {
    AttachmentBuilder,
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    ButtonStyle
} = require('discord.js');

async function createBackup(client) {

    const backupDir = path.join(__dirname, '..', 'backups');

    if (!fs.existsSync(backupDir)) {

        fs.mkdirSync(backupDir);
    }

    const date = new Date();

    const filename =
        `backup-${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()}-${date.getHours()}-${date.getMinutes()}.sql`;

    const filepath = path.join(backupDir, filename);

    await mysqldump({

         connection: {
            host: process.env.DB_HOST,
            port: process.env.DB_PORT,
            user: process.env.DB_USER,
            password: process.env.DB_PASS,
            database: process.env.DB_NAME
        },

        dumpToFile: filepath
    });

    const archiver = require('archiver');

    const zipPath = filepath.replace('.sql', '.zip');

    const output = fs.createWriteStream(zipPath);

    const archive = archiver('zip', {
        zlib: { level: 9 }
    });

    archive.pipe(output);

    archive.file(filepath, {
        name: filename
    });

await archive.finalize();

    const channel = await client.channels.fetch(
        process.env.BACKUP_CHANNEL_ID
    );

    const attachment = new AttachmentBuilder(zipPath);

    const stats = fs.statSync(filepath);
    const fileSize = (stats.size / 1024 / 1024).toFixed(2);

    const embed = new EmbedBuilder()
        .setColor('#00ff99')
        .setTitle('📦 DATABASE BACKUP SUCCESS')
        .setDescription(
            'Backup database berhasil dibuat dan dikirim.'
        )
        .addFields(
            {
                name: '📁 File Backup',
                value: `\`${filename}\``,
                inline: false
            },
            {
                name: '💾 Ukuran',
                value: `${fileSize} MB`,
                inline: true
            },
            {
                name: '🕒 Waktu',
                value: `<t:${Math.floor(Date.now() / 1000)}:F>`,
                inline: true
            },
            {
                name: '📊 Status',
                value: '```diff\n+ SUCCESS\n```',
                inline: false
            }
        )
        .setFooter({
            text: 'Automatic SQL Backup System'
        })
        .setTimestamp();

    const message = await channel.send({
        embeds: [embed],
        files: [attachment]
    });

    const fileUrl = message.attachments.first().url;

    const row = new ActionRowBuilder()
        .addComponents(
            new ButtonBuilder()
                .setLabel('Download Backup')
                .setEmoji('📥')
                .setStyle(ButtonStyle.Link)
                .setURL(fileUrl)
        );

    await message.edit({
        embeds: [embed],
        components: [row]
    });
}

function clearOldBackups(dir) {

    const files = fs.readdirSync(dir);

    if (files.length <= 10) return;

    const sorted = files.sort((a, b) => {

        const aPath = path.join(dir, a);
        const bPath = path.join(dir, b);

        return fs.statSync(aPath).mtimeMs -
               fs.statSync(bPath).mtimeMs;
    });

    while (sorted.length > 10) {

        const file = sorted.shift();

        fs.unlinkSync(path.join(dir, file));
    return path.basename(zipPath);
    }
}

function startAutoBackup(client) {

    cron.schedule('* * * * *', async () => {

        console.log('AUTO BACKUP START');

        try {

            await createBackup(client);

            console.log('BACKUP SUCCESS');

        } catch (err) {

            console.log('BACKUP ERROR:');
            console.log(err);
        }
    });
}

module.exports = {
    createBackup,
    startAutoBackup
};