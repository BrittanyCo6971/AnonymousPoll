import { DeployFunction } from 'hardhat-deploy/types';
import { HardhatRuntimeEnvironment } from 'hardhat/types';

const func: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  const deployedAnonymousPoll = await deploy('AnonymousPoll', {
    from: deployer,
    args: [], 
    log: true,
  });

  console.log(`AnonymousPoll contract deployed at: ${deployedAnonymousPoll.address}`);
};

export default func;
func.id = 'deploy_AnonymousPoll';
func.tags = ['AnonymousPoll'];
