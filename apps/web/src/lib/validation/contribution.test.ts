import { describe,expect,it } from "vitest";
import { contributionSchema } from "./contribution";
const base={option:"sponsor_1",amountPaise:350000,name:"Test Donor",email:"",phone:"",idempotencyKey:"67e55044-10b1-426f-9247-bb680e5fe0c8"};
describe("contribution validation",()=>{
  it("accepts the configured fixed amount",()=>expect(contributionSchema.safeParse(base).success).toBe(true));
  it("rejects fixed-price tampering",()=>expect(contributionSchema.safeParse({...base,amountPaise:10000}).success).toBe(false));
  it("rejects a custom amount below the minimum",()=>expect(contributionSchema.safeParse({...base,option:"general",amountPaise:9999}).success).toBe(false));
});

