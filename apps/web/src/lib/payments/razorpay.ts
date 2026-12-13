import { createHmac,timingSafeEqual } from "node:crypto";
function equalHex(actual:string,expected:string){try{const a=Buffer.from(actual,"hex"),b=Buffer.from(expected,"hex");return a.length===b.length&&timingSafeEqual(a,b)}catch{return false}}
export function verifyCheckoutSignature(orderId:string,paymentId:string,signature:string,secret:string){return equalHex(signature,createHmac("sha256",secret).update(`${orderId}|${paymentId}`).digest("hex"));}
export function verifyWebhookSignature(rawBody:string,signature:string,secret:string){return equalHex(signature,createHmac("sha256",secret).update(rawBody).digest("hex"));}

