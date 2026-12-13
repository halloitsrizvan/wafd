import { PaymentStatus } from "@/components/payment-status";
export default async function Status({params,searchParams}:{params:Promise<{id:string}>,searchParams:Promise<{token?:string}>}){const {id}=await params;const {token=""}=await searchParams;return <section style={{maxWidth:720,margin:"70px auto"}}><PaymentStatus id={id} initialToken={token}/></section>}

