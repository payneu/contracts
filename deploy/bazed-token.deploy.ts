// we import what we need from the #rocketh alias, see ../rocketh.ts
import { deployScript, artifacts } from "#rocketh";

export default deployScript(
  async ({ deploy, namedAccounts }) => {
    const { deployer } = namedAccounts;

    const contract = await deploy("BazedToken", {
      account: deployer,
      artifact: artifacts.BazedToken,
      args: [],
    });

    // await verify(contract.address, [])

  },
  // finally you can pass tags and dependencies
  { tags: ["deploy-bazed"] }
);