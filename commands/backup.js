const {
    SlashCommandBuilder
} = require('discord.js');

const backupService = require('../services/backupService');

module.exports = {

    data: new SlashCommandBuilder()

        .setName('backup')
        .setDescription('Backup database sekarang'),

    async execute(interaction) {

        if (interaction.user.id !== process.env.OWNER_ID) {

            return interaction.reply({
                content: 'Bukan owner bot',
                ephemeral: true
            });
        }

        await interaction.reply({
    embeds: [
        {
            color: 0xffff00,
            title: '⏳ BACKUP DATABASE',
            description:
                'Sedang membuat backup database...\nHarap tunggu sebentar.',
            footer: {
                text: 'SQL Backup Service'
            },
            timestamp: new Date()
        }
    ]
});

        try {

            const result = await backupService.createBackup(
                interaction.client
            );

    await interaction.editReply({
        embeds: [
            {
                color: 0x00ff99,
                title: '✅ BACKUP BERHASIL',
                description:
                    `Database berhasil dibackup.`,
                fields: [
                    {
                        name: '📁 Nama File',
                        value: `\`${result}\``
                    },
                    {
                        name: '📊 Status',
                        value: '```diff\n+ SUCCESS\n```'
                    }
                ],
                footer: {
                    text: 'Backup System'
                },
                timestamp: new Date()
            }
        ]
    });

        } catch (err) {

            console.log(err);

            interaction.editReply('❌ Gagal backup database');
        }
    }
};