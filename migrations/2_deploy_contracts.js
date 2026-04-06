const CrowdFunding = artifacts.require("CrowdFunding");

module.exports = function (deployer) {
  // Set target = 5 ether, deadline = 10 minutes
  const target = web3.utils.toWei('5', 'ether');
  const deadlineInSeconds = 600;
  deployer.deploy(CrowdFunding, target, deadlineInSeconds);
};
