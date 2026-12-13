import { randomBytes, randomUUID } from "node:crypto";
export type DemoContribution={id:string;token:string;name:string;option:string;amountPaise:number;status:"pending"|"captured"|"refunded";receiptNumber?:string;createdAt:string};
const root=globalThis as unknown as {demoContributions?:Map<string,DemoContribution>};
export const demoContributions=root.demoContributions??=new Map();
export function createDemo(input:Omit<DemoContribution,"id"|"token"|"status"|"createdAt">){const row={...input,id:randomUUID(),token:randomBytes(24).toString("base64url"),status:"pending" as const,createdAt:new Date().toISOString()};demoContributions.set(row.id,row);return row;}
export function getDemo(id:string,token:string){const row=demoContributions.get(id);return row?.token===token?row:null;}

