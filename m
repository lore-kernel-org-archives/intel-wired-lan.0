Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F382606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 16:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6LGHi+jT;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FdUirtqj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 743F586592;
	Thu,  3 Dec 2026 16:28:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BDqt-OFAFrJ1; Thu,  3 Dec 2026 16:28:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACC1C86597
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796315288;
	b=jlB9WQnw4PGTiv9RAN76sfKLAYadeEsbHScNKnVxtaM2LKzQZEUKGehxmdI3feMYhWUJ
	 TOE8xRbMV19zMD/s06n77F6Ell1UX27py4uP51nmXOX4huYx9sIXEhQ53FkZiCAaH4+4h
	 kjMwDq+CJcdug0GfDiQpPDj8ozLRMstYmgWopAzzqyagbShuzQgOL+I8x5gwiubJEZxQV
	 BxDGepQIMAFRKo9vuCvE6gpi91et1vtQC3NDxcdvYG69RWvPbvnVZEmEILdmq5gPvmtuj
	 bn2VQXr7U3FVKCDtkmVHvlxHLUcJnFaKbJUhnkmVXmrZMTqd9XCLHHnvFdx3HTPj+6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796315288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uW04mmc132+9+WPv4SOQ8o0YcKp9u2V9/nbIdsXfflA=;
	b=otm0luaMtLh13FO6Ju+Of8x71kdvtDIZxsOUTJxSR7yP99LJg0OEsLqapcm/mTcW1w6U
	 F8254a/NF77couC8UwJC0jd0jDW1NWGASAcDAyReX9vZhjg0ZFpS5TB+ixuoJT/I48NLV
	 3dImuVbQvcp6sVmavzpayFT4UZEPXI7LLxJyBWs9/EJDj/dL7uI2t9J3IAdwNRdMzpnVK
	 rjN+ZizYCUGACZAJQywSmyzuNdQ0VoS08AWolbmDwW+g7qtpyd+5J2SqCuY/t3hIEFzs1
	 wKn/I8zMx+6AEABU64u+RxlQi2OX46N+9kgDT3xj/NP0SgKU7Nf/uERtZjojpEW0slQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796315288;
	bh=uW04mmc132+9+WPv4SOQ8o0YcKp9u2V9/nbIdsXfflA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6LGHi+jTDiA4OaFGkn8/cGBRaq+f8NF3u6+3UHCCrlnEjK5TT48ioDyxabdHdGtqV
	 NxUXnP7SOLLKP/UdGjs4YpcktMjJAvC1g79uENOWgkBb5YU77Xc14iIytUx7Qq+HCt
	 sSd9T8UVKv3BDLRE5uFh3hsL0LlNRjyjSNxiDuEUDJVN1xonq91nj4a8J8zYryo9OU
	 L6a8iy7/oK1Ck5ifhGUGLVojxBk6+f3M96Vm2Znt6r/RmlT6t1pc68iJ2TgH4Vshv5
	 qj5AlDrfupw0dxKZg+rjStrNdynrd66OhwMi4QfZ1Rp3tcAdMSxz32HYpm/YSLe810
	 4bSlTJxir5nnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACC1C86597;
	Thu,  3 Dec 2026 16:28:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 661B63DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:28:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 57B4E40A9A
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PgIq8CI48R_D for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 16:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 93C4B40A45
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=jramaseu@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=FdUirtqj
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93C4B40A45
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796315283;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=uW04mmc132+9+WPv4SOQ8o0YcKp9u2V9/nbIdsXfflA=;
 b=FdUirtqjCBX87AVpqOzPbd6DB7EZiChsfjvh+k2GEDsYcS3njpe2vxaAGcYsxc9xfTDYe5
 NHdKt1jWDlE7vdZ5aITW6khs/BUHKYJ5HJis56oAXhLS/02dxWq0lt2tux7b13FB03exX9
 sSCxNpPP8eI3TdYTK86aDPCI+FpHhbE=
X-MC-Rep: binary re
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-s3IiIZzJPeGKr2TqsicrtQ-1; Thu, 3 Dec 2026 16:28:00 +0000
X-MC-Unique: s3IiIZzJPeGKr2TqsicrtQ-1
X-Mimecast-MFC-AGG-ID: s3IiIZzJPeGKr2TqsicrtQ_1796315280
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-375bac6bd21so4779eec.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 03 Dec 2026 08:28:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796315280; x=1796920080;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uW04mmc132+9+WPv4SOQ8o0YcKp9u2V9/nbIdsXfflA=;
 b=Qh/27NiV+8vzpDUMbaKrK5Up/BpfyR33vOTuIaygXkA8z/xTq/8Dg5h/AwE4jUWmLP
 CSw8QXYpRLoh8qqufbDbT4V2Em6nl0/JQH8toLmcOXdvqSCdVYwWoWAFH42dCE2s6SlS
 N2A2q4gOdruL+6VDt9fNrcSQwi31nOPCtJmm533P31XTzqKLIirl7Yhi3w3Ajh4uOds9
 F+5VWUlPTBSKaFsGKHPaKPx0Uv0Bd0LXsxML+1hppCNpzJvPQcYPM/iNwytGj688WJmE
 juLnWHCerJoIdDR6UkiFGV7k54wvrwBZhyY3a/Hg6Xbe7gA5u+iu2ruwTWVhX/3Wg2k4
 RpvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHTIugNvWLP56lywqAD5aJnQZLSWggpGhuTjvL/ZEqQZPBt7lYuteo5Zt3lvixLeOW7zXxP3QC4nydV1hYDAWI=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/AmcKTlv3x8BjhYwb06EEZtn8EJ9AO6XL0clb/N4Lw7nSMIBr8
 zz2I/bXoiHcY1QQGqyLpS3XVi4ZPoiiuobM8xsSbk071i+/cM++1cVztsyWIKy39cYGNRD0Lf0K
 Gk4B+JXwZx5wwYyFv3YCuQY39BmWoUyCYshWqADvlvoGGhWxXnTu1I/S5zSNvG+/Y3FyBvYpOUm
 cKegPT/JeEpMbYpbBoxALYy9/cB7IsMqIZiwsYkO36xjPnlA==
X-Gm-Gg: AZFdTZd+/r8yJhZ9OI8wf3vuKPZ6OdfNKaxT3UMXlpJy6NmOZVurnp5lgcUhlle3IoJ
 BWkSgVxiovlPv05OMFcZ05rjCl/FyN2/Sh9wepZO6UV6HiYUyXZ6rvjQjzdp0dOCH6/R3m6Sm0M
 MpF6l8nin7C2oQESAiFtA1zakNdtn0X/f8d6lzxY4/fd9331bl8KJcxn1j
X-Received: by 2002:a05:693c:2d8a:b0:386:ebd4:c0e4 with SMTP id
 5a478bee46e88-38742d7ff8fmr3229041eec.16.1796315279505; 
 Thu, 03 Dec 2026 08:27:59 -0800 (PST)
X-Received: by 2002:a05:693c:2d8a:b0:386:ebd4:c0e4 with SMTP id
 5a478bee46e88-38742d7ff8fmr3229012eec.16.1796315278952; Thu, 03 Dec 2026
 08:27:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126123114.893916-1-jramaseu@redhat.com>
 <20261126123114.893916-3-jramaseu@redhat.com>
 <e8a1046e-c129-414f-9e90-d165c863c856@intel.com>
In-Reply-To: <e8a1046e-c129-414f-9e90-d165c863c856@intel.com>
From: Jakub Ramaseuski <jramaseu@redhat.com>
Date: Thu, 3 Dec 2026 17:27:32 +0100
X-Gm-Features: Aa3M54o9KLzHpf9GuWRKQngg_aTsTtxrU5ZKk3cv3h1BsgS2x1OeaYb34PYAaEg
Message-ID: <CAMxPHxvb=YtHioYN_Gow+sev4NJ-=RaraJ7urBpPkZz3Zx0APw@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/3] ice: share default RSS hash profiles between
 PFs
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: anthony.l.nguyen@intel.com, intel-wired-lan@lists.osuosl.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mmNmB-8Bzo_E0R9qrhyjIzT3ruxqqir8_KKhKN0TD1k_1796315280
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative;
	boundary="0000000000001b65360661bd3e38"
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001b65360661bd3e38
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 2:39=E2=80=AFPM Przemek Kitszel <
przemyslaw.kitszel@intel.com> wrote:
> On 11/26/26 1:31 PM, Jakub Ramaseuski wrote:
> > ...
> > +      * The NACs of E825C, and devices without a serial number,
>
> I would not care about devices w/o DNS - those are strictly "pre-prod",
> and if someone at intel (those should not leave our lab) would have such
> cards, it will be sufficient to just use only one per machine, or to
> program DNS number to some other value.
>
Got it, will drop the DSN part.
> --
> For the 2 NAC mode, it bothers me after working with the code around,
> that it was melted with the "whole device" thing, except its shared
> or not depending on the topic. Would be great to add one more level of
> common abstraction. Of course its not easy given there are multiple
> series in flight that touch the code.
> (this is not an action item for you, just saying that improvement here
> would be much welcomed by me personally)
> > ...
> >       struct ice_netdev_priv *np =3D netdev_priv(netdev);
> >       struct ice_vsi *vsi =3D np->vsi;
> >       struct ice_pf *pf =3D vsi->back;
> > -     struct ice_rss_hash_cfg cfg;
> > +     struct ice_rss_hash_cfg cfg =3D {};
> rct
Did not notice this, I'll reorder.
> > ...
> > + * Return: the adapter of the PF, if its PFs may share profile IDs of
@blk,
> > + * NULL otherwise.
> > + */
> > +static struct ice_adapter *
> > +ice_shared_profs_adapter(struct ice_hw *hw, enum ice_block blk)
> > +{
> > +     struct ice_pf *pf =3D hw->back;
> > +
> > +     if (blk !=3D ICE_BLK_RSS || !pf->adapter ||
!pf->adapter->rss_prof_share)
> I guess pf->adapter cannot be null
>
I assume it could be NULL for a PF in recovery mode.
> > +             return NULL;
> > ...
> > +     u16 i;
>
> the default type for variable is "int", and loop counters should be
> declared in the loop header>
> > +
> > +     if (symm)
> > +             return false;> > ...> > +     DEFINE_RAW_FLEX(struct
ice_aqc_alloc_free_res_elem, buf, elem, 1);
> > +     u16 res_type, idx;
> > +     int status;>>in new code please name the variable "err", not
"status"
> we ban guard()() in netdev, scoped_guard() is fine
>
> > +
> > +     sp =3D share ? ice_find_shared_prof(adapter, es, fvw) : NULL;
> > ...
> > +     /* Firmware hands out unused IDs only, an entry for the ID is a
stale
> > +      * one, left from before a reset that cleared the IDs of all PFs.
> > +      */
>
> should we clear those at reset?
We do; this is for suspend/resume. Will reword or remove the comment.
>
> >  +     sp =3D ice_find_shared_prof_id(adapter, *prof_id);
> > ...
> >  +     /* without an entry the ID just stays private to the PF */
>
> too many comments - general rule is to avoid (esp. in the AI era),
> it's fine to comment about something that is not inferrable from the
> code, like FW/HW behavior

Hi, thank you for guidance, I'll try to work in this feedback
to the v2 (hopefully) this week. As towards the thrashing rule under
the third patch, I guess I'll follow and resort to sending
it as whole via iwl-next, so once again thank you for your time!

--0000000000001b65360661bd3e38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Fri, Nov 27, 2026 at 2:39=E2=80=AFPM Przemek Kitszel &l=
t;<a href=3D"mailto:przemyslaw.kitszel@intel.com">przemyslaw.kitszel@intel.=
com</a>&gt; wrote:<br>&gt; On 11/26/26 1:31 PM, Jakub Ramaseuski wrote:<br>=
&gt; &gt; ...<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0* The NACs of E825C, and d=
evices without a serial number,<br>&gt;<br>&gt; I would not care about devi=
ces w/o DNS - those are strictly &quot;pre-prod&quot;,<br>&gt; and if someo=
ne at intel (those should not leave our lab) would have such<br>&gt; cards,=
 it will be sufficient to just use only one per machine, or to<br>&gt; prog=
ram DNS number to some other value.<br>&gt;<br>Got it, will drop the DSN pa=
rt.<br>&gt; --<br>&gt; For the 2 NAC mode, it bothers me after working with=
 the code around,<br>&gt; that it was melted with the &quot;whole device&qu=
ot; thing, except its shared<br>&gt; or not depending on the topic. Would b=
e great to add one more level of<br>&gt; common abstraction. Of course its =
not easy given there are multiple<br>&gt; series in flight that touch the c=
ode.<br>&gt; (this is not an action item for you, just saying that improvem=
ent here<br>&gt; would be much welcomed by me personally)<br>&gt; &gt; ...<=
br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0 struct ice_netdev_priv *np =3D netdev_pri=
v(netdev);<br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0 struct ice_vsi *vsi =3D np-&gt=
;vsi;<br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0 struct ice_pf *pf =3D vsi-&gt;back;=
<br>&gt; &gt; - =C2=A0 =C2=A0 struct ice_rss_hash_cfg cfg;<br>&gt; &gt; + =
=C2=A0 =C2=A0 struct ice_rss_hash_cfg cfg =3D {};<br>&gt; rct<br>Did not no=
tice this, I&#39;ll reorder.<br>&gt; &gt; ...<br>&gt; &gt; + * Return: the =
adapter of the PF, if its PFs may share profile IDs of @blk,<br>&gt; &gt; +=
 * NULL otherwise.<br>&gt; &gt; + */<br>&gt; &gt; +static struct ice_adapte=
r *<br>&gt; &gt; +ice_shared_profs_adapter(struct ice_hw *hw, enum ice_bloc=
k blk)<br>&gt; &gt; +{<br>&gt; &gt; + =C2=A0 =C2=A0 struct ice_pf *pf =3D h=
w-&gt;back;<br>&gt; &gt; +<br>&gt; &gt; + =C2=A0 =C2=A0 if (blk !=3D ICE_BL=
K_RSS || !pf-&gt;adapter || !pf-&gt;adapter-&gt;rss_prof_share)<br>&gt; I g=
uess pf-&gt;adapter cannot be null<br>&gt;<br>I assume it could be NULL for=
 a PF in recovery mode.<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 return NULL;<br>&gt; &gt; ...<br>&gt; &gt; + =C2=A0 =C2=A0 u16 i;<br=
>&gt;<br>&gt; the default type for variable is &quot;int&quot;, and loop co=
unters should be<br>&gt; declared in the loop header&gt;<br>&gt; &gt; +<br>=
&gt; &gt; + =C2=A0 =C2=A0 if (symm)<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 return false;&gt; &gt; ...&gt; &gt; + =C2=A0 =C2=A0 DEFIN=
E_RAW_FLEX(struct ice_aqc_alloc_free_res_elem, buf, elem, 1);<br>&gt; &gt; =
+ =C2=A0 =C2=A0 u16 res_type, idx;<br>&gt; &gt; + =C2=A0 =C2=A0 int status;=
&gt;&gt;in new code please name the variable &quot;err&quot;, not &quot;sta=
tus&quot;<br>&gt; we ban guard()() in netdev, scoped_guard() is fine<br>&gt=
;<br>&gt; &gt; +<br>&gt; &gt; + =C2=A0 =C2=A0 sp =3D share ? ice_find_share=
d_prof(adapter, es, fvw) : NULL;<br>&gt; &gt; ...<br>&gt; &gt; + =C2=A0 =C2=
=A0 /* Firmware hands out unused IDs only, an entry for the ID is a stale<b=
r>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0* one, left from before a reset that clea=
red the IDs of all PFs.<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0*/<br>&gt;<br>&g=
t; should we clear those at reset?<br>We do; this is for suspend/resume. Wi=
ll reword or remove the comment.<br>&gt;<br>&gt; &gt; =C2=A0+ =C2=A0 =C2=A0=
 sp =3D ice_find_shared_prof_id(adapter, *prof_id);<br>&gt; &gt; ...<br>&gt=
; &gt; =C2=A0+ =C2=A0 =C2=A0 /* without an entry the ID just stays private =
to the PF */<br>&gt;<br>&gt; too many comments - general rule is to avoid (=
esp. in the AI era),<br>&gt; it&#39;s fine to comment about something that =
is not inferrable from the<br>&gt; code, like FW/HW behavior<br><br>Hi, tha=
nk you for guidance, I&#39;ll try to work in this feedback<br>to the v2 (ho=
pefully) this week. As towards the thrashing rule under<br>the third patch,=
 I guess I&#39;ll follow and resort to sending<br>it as whole via iwl-next,=
 so once again thank you for your time!</div>

--0000000000001b65360661bd3e38--

