import { NextResponse } from "next/server"; import { getDemo } from "@/lib/demo/store";
export async function GET(request:Request,{params}:{params:Promise<{id:string}>}){const {id}=await params;const token=request.headers.get("authorization")?.replace(/^Bearer /,"")??new URL(request.url).searchParams.get("token")??"";const row=getDemo(id,token);if(!row)return NextResponse.json({error:"Not found"},{status:404});return NextResponse.json({id:row.id,status:row.status,amountPaise:row.amountPaise,receiptNumber:row.receiptNumber});}

