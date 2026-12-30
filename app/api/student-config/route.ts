export const dynamic = 'force-dynamic'
export function GET() {
  const url = process.env.STUDENT_SUPABASE_URL
  const key = process.env.STUDENT_SUPABASE_PUBLISHABLE_KEY
  if (!url || !/^https:\/\/[a-z0-9]+\.supabase\.co$/.test(url) || !key?.startsWith('sb_publishable_')) {
    return Response.json({configured:false}, {status:503})
  }
  return Response.json({url,key}, {headers:{'Cache-Control':'no-store'}})
}
