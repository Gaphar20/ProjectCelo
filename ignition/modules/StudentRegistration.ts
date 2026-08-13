import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("StudentRegistrationModule", (m) => {
  const studentregistration = m.contract("StudentRegistration");

  // m.call(counter, "incBy", [5n]);

  return { studentregistration };
});
