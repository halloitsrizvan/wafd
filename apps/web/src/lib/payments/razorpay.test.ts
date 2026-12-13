import {createHmac} from "node:crypto";import{describe,expect,it}from"vitest";import{verifyCheckoutSignature,verifyWebhookSignature}from"./razorpay";
describe("Razorpay signatures",()=>{it("accepts an exact checkout HMAC",()=>{const s=createHmac("sha256","secret").update("order|payment").digest("hex");expect(verifyCheckoutSignature("order","payment",s,"secret")).toBe(true)});it("rejects invalid webhook signatures",()=>expect(verifyWebhookSignature("body","00","secret")).toBe(false));});

