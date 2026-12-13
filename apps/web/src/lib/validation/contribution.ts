import { z } from "zod";
export const fixedAmounts:Record<string,number>={sponsor_1:350000,sponsor_3:1050000,sponsor_6:2100000,sponsor_12:4200000};
export const contributionSchema=z.object({option:z.enum(["general","sponsor_1","sponsor_3","sponsor_6","sponsor_12"]),amountPaise:z.number().int().min(10000).max(100000000),name:z.string().trim().min(2).max(120),email:z.string().email().optional().or(z.literal("")),phone:z.string().regex(/^[+0-9 ()-]{7,20}$/).optional().or(z.literal("")),idempotencyKey:z.string().uuid()}).superRefine((v,ctx)=>{const fixed=fixedAmounts[v.option];if(fixed&&v.amountPaise!==fixed)ctx.addIssue({code:"custom",path:["amountPaise"],message:"Amount does not match the selected sponsorship"});});

