import { NextResponse } from "next/server";
export async function POST(request:Request){if(!process.env.CRON_SECRET||request.headers.get("authorization")!==`Bearer ${process.env.CRON_SECRET}`)return NextResponse.json({error:"Unauthorized"},{status:401});if(!process.env.RAZORPAY_KEY_SECRET||!process.env.SUPABASE_SERVICE_ROLE_KEY)return NextResponse.json({error:"Real payment configuration incomplete"},{status:503});return NextResponse.json({checked:0,note:"Query unresolved attempts, fetch each provider payment, and apply monotonic transitions."});}

