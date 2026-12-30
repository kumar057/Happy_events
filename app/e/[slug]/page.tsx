import { notFound } from "next/navigation";
import { supabase } from "@/lib/supabase";
export default async function PublicEvent({params}:{params:Promise<{slug:string}>}) {
 const {slug}=await params; if(!supabase)notFound();
 const {data}=await supabase.from("events").select("content,title").eq("slug",slug).eq("is_published",true).single();
 if(!data)notFound(); const event=data.content as Record<string,string>;
 return <main className="public-event" style={{background:event.background||"#f8f2ea",color:event.accent||"#987"}}><article className="event-paper"><small>YOU'RE INVITED</small><div className="event-ornament">✿</div><h1>{event.title||data.title}</h1><p>{event.subtitle}</p><div className="event-divider"/><strong>{event.date}</strong><span>{event.time}</span><span>{event.venue}</span><div className="event-divider"/><p>{event.details}</p><small>WITH LOVE, {(event.host||"").toUpperCase()}</small></article><p className="powered">Made with EventNest Studio</p></main>;
}