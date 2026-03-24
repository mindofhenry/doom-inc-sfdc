// DOOM Inc — Lead Seed Data
// Run via: sf apex run --file scripts/apex/seed_leads.apex --target-org devorg
// Creates 20 Leads covering all routing rules, SLA tiers, ICP fits, and personas.

List<Lead> leads = new List<Lead>();

// ─── ENTERPRISE + CISO → Sarah Chen ─────────────────────────────────────────
leads.add(new Lead(
    FirstName='Victoria', LastName='Nakamura', Company='Fortress Financial',
    Title='CISO', Email='v.nakamura@fortress.mock',
    GTM_Segment__c='Enterprise', Persona__c='CISO',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=92, Outbound_Sequence__c='ENT-CISO-01',
    LeadSource='Web'
));
leads.add(new Lead(
    FirstName='Raymond', LastName='Okafor', Company='Vantage Systems',
    Title='Chief Information Security Officer', Email='r.okafor@vantage.mock',
    GTM_Segment__c='Enterprise', Persona__c='CISO',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=88, Outbound_Sequence__c='ENT-CISO-01',
    LeadSource='Other'
));
// ─── ENTERPRISE + VP OF SECURITY → Sarah Chen ───────────────────────────────
leads.add(new Lead(
    FirstName='Diane', LastName='Castellanos', Company='Meridian Corp',
    Title='VP of Security', Email='d.castellanos@meridian.mock',
    GTM_Segment__c='Enterprise', Persona__c='VP of Security',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=85, Outbound_Sequence__c='ENT-VP-01',
    LeadSource='Partner'
));
leads.add(new Lead(
    FirstName='Jonathan', LastName='Price', Company='Axiom Logistics',
    Title='VP Security & Compliance', Email='j.price@axiom.mock',
    GTM_Segment__c='Enterprise', Persona__c='VP of Security',
    SLA_Tier__c='Tier 2 (4hr)', ICP_Fit__c='Moderate',
    Lead_Score__c=74, Outbound_Sequence__c='ENT-VP-01',
    LeadSource='Web'
));
// ─── ENTERPRISE + OTHER PERSONA → Marcus Webb ───────────────────────────────
leads.add(new Lead(
    FirstName='Priya', LastName='Mehta', Company='Redwood Capital',
    Title='IT Director', Email='p.mehta@redwood.mock',
    GTM_Segment__c='Enterprise', Persona__c='IT Director',
    SLA_Tier__c='Tier 2 (4hr)', ICP_Fit__c='Moderate',
    Lead_Score__c=68, Outbound_Sequence__c='ENT-GEN-01',
    LeadSource='Phone Inquiry'
));
leads.add(new Lead(
    FirstName='Marcus', LastName='Tran', Company='Halcyon Industries',
    Title='Security Engineer', Email='m.tran@halcyon.mock',
    GTM_Segment__c='Enterprise', Persona__c='Security Engineer',
    SLA_Tier__c='Tier 3 (24hr)', ICP_Fit__c='Weak',
    Lead_Score__c=41, Outbound_Sequence__c='ENT-GEN-01',
    LeadSource='Web'
));
// ─── MID-MARKET → Mid_Market_Leads queue ────────────────────────────────────
leads.add(new Lead(
    FirstName='Alicia', LastName='Burns', Company='Stratus Tech',
    Title='IT Director', Email='a.burns@stratus.mock',
    GTM_Segment__c='Mid-Market', Persona__c='IT Director',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=80, Outbound_Sequence__c='MM-01',
    LeadSource='Web'
));
leads.add(new Lead(
    FirstName='Derek', LastName='Osei', Company='PineCrest Software',
    Title='CISO', Email='d.osei@pinecrest.mock',
    GTM_Segment__c='Mid-Market', Persona__c='CISO',
    SLA_Tier__c='Tier 2 (4hr)', ICP_Fit__c='Moderate',
    Lead_Score__c=63, Outbound_Sequence__c='MM-01',
    LeadSource='Other'
));
leads.add(new Lead(
    FirstName='Samantha', LastName='Liu', Company='Bridgepoint Analytics',
    Title='VP of Security', Email='s.liu@bridgepoint.mock',
    GTM_Segment__c='Mid-Market', Persona__c='VP of Security',
    SLA_Tier__c='Tier 2 (4hr)', ICP_Fit__c='Moderate',
    Lead_Score__c=57, Outbound_Sequence__c='MM-01',
    LeadSource='Partner'
));
leads.add(new Lead(
    FirstName='Tom', LastName='Ibarra', Company='Clearwave Solutions',
    Title='Security Engineer', Email='t.ibarra@clearwave.mock',
    GTM_Segment__c='Mid-Market', Persona__c='Security Engineer',
    SLA_Tier__c='Tier 3 (24hr)', ICP_Fit__c='Weak',
    Lead_Score__c=32, Outbound_Sequence__c='MM-01',
    LeadSource='Phone Inquiry'
));
// ─── STRATEGIC → Strategic_Leads queue ──────────────────────────────────────
leads.add(new Lead(
    FirstName='Elena', LastName='Vasquez', Company='Titan Global',
    Title='CISO', Email='e.vasquez@titan.mock',
    GTM_Segment__c='Strategic', Persona__c='CISO',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=95, Outbound_Sequence__c='STRAT-01',
    LeadSource='Other'
));
leads.add(new Lead(
    FirstName='Noah', LastName='Fitzgerald', Company='Summit Enterprises',
    Title='VP of Security', Email='n.fitzgerald@summit.mock',
    GTM_Segment__c='Strategic', Persona__c='VP of Security',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=91, Outbound_Sequence__c='STRAT-01',
    LeadSource='Partner'
));
leads.add(new Lead(
    FirstName='Keiko', LastName='Yamamoto', Company='Horizon Dynamics',
    Title='IT Director', Email='k.yamamoto@horizon.mock',
    GTM_Segment__c='Strategic', Persona__c='IT Director',
    SLA_Tier__c='Tier 2 (4hr)', ICP_Fit__c='Moderate',
    Lead_Score__c=72, Outbound_Sequence__c='STRAT-01',
    LeadSource='Web'
));
leads.add(new Lead(
    FirstName='Adrian', LastName='Cole', Company='NorthBridge Group',
    Title='Security Engineer', Email='a.cole@northbridge.mock',
    GTM_Segment__c='Strategic', Persona__c='Security Engineer',
    SLA_Tier__c='Tier 3 (24hr)', ICP_Fit__c='Unqualified',
    Lead_Score__c=18, Outbound_Sequence__c='STRAT-01',
    LeadSource='Web'
));
// ─── DEFAULT CATCH-ALL → Unassigned_Leads queue ─────────────────────────────
leads.add(new Lead(
    FirstName='Carl', LastName='Nguyen', Company='Unknown Industries',
    Title='Other', Email='c.nguyen@unknown.mock',
    GTM_Segment__c=null, Persona__c='Other',
    SLA_Tier__c='Tier 3 (24hr)', ICP_Fit__c='Unqualified',
    Lead_Score__c=10, LeadSource='Web'
));
leads.add(new Lead(
    FirstName='Beth', LastName='Warren', Company='Generic Corp',
    Title='Manager', Email='b.warren@generic.mock',
    GTM_Segment__c=null, Persona__c='Other',
    SLA_Tier__c='Tier 3 (24hr)', ICP_Fit__c='Unqualified',
    Lead_Score__c=5, LeadSource='Phone Inquiry'
));
// ─── MIXED HIGH-URGENCY — tests Flow trigger ─────────────────────────────────
leads.add(new Lead(
    FirstName='Simone', LastName='Adeyemi', Company='Corex Ventures',
    Title='CISO', Email='s.adeyemi@corex.mock',
    GTM_Segment__c='Mid-Market', Persona__c='CISO',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=87, Outbound_Sequence__c='MM-01',
    LeadSource='Web'
));
leads.add(new Lead(
    FirstName='James', LastName='Hollis', Company='Ironclad Defense',
    Title='VP of Security', Email='j.hollis@ironclad.mock',
    GTM_Segment__c='Strategic', Persona__c='VP of Security',
    SLA_Tier__c='Tier 1 (respond in 1hr)', ICP_Fit__c='Strong',
    Lead_Score__c=90, Outbound_Sequence__c='STRAT-01',
    LeadSource='Partner'
));

// ─── INSERT ──────────────────────────────────────────────────────────────────
insert leads;
System.debug('Seeded ' + leads.size() + ' DOOM Inc leads.');
