const path = require("path");

module.exports = {
  contracts_build_directory: path.join(__dirname, "build/contracts"),

  networks: {
    development: {
      host: "127.0.0.1", // Local Ganache host
      port: 7545,        // Ganache GUI port
      network_id: "*",   // Match any network id
    },
  },

  compilers: {
    solc: {
      version: "0.8.19", // ✅ make sure this matches your contract pragma
    },
  },
};
