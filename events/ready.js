const backupService = require('../services/backupService');

module.exports = {

    name: 'clientReady',

    async execute(client) {

        console.log(`${client.user.tag} online`);

        backupService.startAutoBackup(client);
    }
};