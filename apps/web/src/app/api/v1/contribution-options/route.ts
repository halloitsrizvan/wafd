import { NextResponse } from "next/server";
export async function GET(){return NextResponse.json({data:[{id:"general",name:"General contribution",kind:"custom",minAmountPaise:10000,maxAmountPaise:100000000},{id:"sponsor_1",name:"Student sponsorship — one month",kind:"fixed",amountPaise:350000},{id:"sponsor_3",name:"Student sponsorship — three months",kind:"fixed",amountPaise:1050000},{id:"sponsor_6",name:"Student sponsorship — six months",kind:"fixed",amountPaise:2100000},{id:"sponsor_12",name:"Student sponsorship — one year",kind:"fixed",amountPaise:4200000}],provisional:true});}

