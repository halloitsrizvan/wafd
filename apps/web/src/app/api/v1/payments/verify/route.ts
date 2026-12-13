import { NextResponse } from "next/server";import{verifyCheckoutSignature}from"@/lib/payments/razorpay";
export async function POST(request:Request){const secret=process.env.RAZORPAY_KEY_SECRET;if(!secret)return NextResponse.json({error:"Gateway unavailable"},{status:503});const body=await request.json().catch(()=>null);if(!body||!verifyCheckoutSignature(body.orderId,body.paymentId,body.signature,secret))return NextResponse.json({error:"Invalid signature"},{status:401});return NextResponse.json({status:"pending_verification"},{status:202});}

