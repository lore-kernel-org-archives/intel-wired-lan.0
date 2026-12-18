Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5489606A339
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FbfgK+cO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfpm9TMo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9932382109;
	Fri, 18 Dec 2026 14:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLF_c2P4pjwX; Fri, 18 Dec 2026 14:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BCC1882126
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603547;
	b=lp9Ma3/T9BiOSXNhc6HNcdKB8zbFnSQZcKzVx+NYPAFmiZtQ7ZRzo4mW799KCxtMTomy
	 P8XdPXYwAErjqS2JfKpk/PfEOOJDe8jICeyST7+hjNCRpPdzwt9FblqtozB5KBmwHt6Di
	 vOmmC2/Wm5UEMyznvuLp+7Y10rhCRTpGW0JT3634rhjOShOxhi68hzojgjf2M9qgD7Rha
	 2haZAelwbnUoylx4W3lqxpk16NMZf4vh4w+EJgwmB1YfvUWD6fvsBCjowcY8n2x0oFuWV
	 +tWxb3LEubi5iVUpw7oLAIfcuhZSfZdxVeaxzx5w3lJj2Zc4ZkEDAADGBcXZC0PWIgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=+IcpIpwOwqT0BhxKRF5yX1mwSIbtrkJ5RPN+EUvTT24=;
	b=JpwK8ns//VmNaq0ksO7z9xKwE1TNIaslD0J+/ZXbIPVc+R/lY4+6JVTlQccbpJdk17j1
	 HvMtTveEzX9eStdPSJTspm8yk4KytZ2cA24IDVw1tS9wIZG2I5fw5TD4/chq3lbyPzeRl
	 vPsZ97G0pTYEzlIbWI1dX8taUHuVfwjyhBUbxSI/x9CaRuAkmLMZhGkaH14wsRwOS6Lh7
	 VclOcH6PKzaBikslw3u/sYgfmEJr1jLgwByjvLCYqSYUFPqP+wXe8SF+Lh1I7g9Hn85Ax
	 0K2l1YWxs5cIVxWzdUM3OquZ1E8yblrm9Boxw/ZRBESANDaNX+NSOv5xsFpTq4UDpXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfpm9TMo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797603547;
	bh=+IcpIpwOwqT0BhxKRF5yX1mwSIbtrkJ5RPN+EUvTT24=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=FbfgK+cOiTsXfsjCjnSMZvic6PUz/W0xZM653KTaCtrBtUHKoEAb18q9H5+a7EZxr
	 1NGmwlmvos8y1Eof7r0gNKU5RWdXZ4UUmUete5c9ld0yR6SldN31faeEB0luen+HV4
	 LeS4jkmkP8x7NowcokmXcAFZKXkHoXgbL9bXVT3EjQL3yMGzFVtXgLb73KD1Kf9sPg
	 V1adJaXYg+56C2Owy1MRbHyfP3SPzf0TbcTnmEMGd4t1ttESVeFu7c9YpWm3VbXt+Q
	 zGzZ8OAOYJR6oabY/JM2fVreCtsxQr+HU4BV1aZKcR5UlOyz3oxxuwVjTuEJUmFqZL
	 vp7063U0zjIIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCC1882126;
	Fri, 18 Dec 2026 14:19:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 59F04364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:19:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4BAA582126
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aMilRH1d9m4u for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:19:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D0E882109
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hfpm9TMo
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D0E882109
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:19:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 787796182F;
 Fri, 18 Dec 2026 14:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDE61F000DB;
 Fri, 18 Dec 2026 14:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603543;
 bh=+IcpIpwOwqT0BhxKRF5yX1mwSIbtrkJ5RPN+EUvTT24=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hfpm9TMo/eQjZTeMkJMayNP00LnYUO5K3BviVyCCUIC9PiN74f8sbUKZFw3dD+DOY
 7tdVt7h0MZaOB6hcgK3LfpQYS49KtV77Q5ai/0FsmisHrNSfWl4EkAJqCXHoj+Jt9o
 057gvT7wIDa/IWQMZ6JfBrLsLNmo+ohAyccW6fqOQnD4bEY4wTCpSlW4wkBADttYnT
 hbaG3qczjifhK+IQvYJyMnR+7y8ex4S5T5lruxplgP3wzbhHCtrUoIl0lCjFeLt7VB
 BCRs3yMfStzYRX2QHLQO4g3VJtlbVqX0TMqpeLsHFicmnj0bEbijRQMnVA6xslN/Pl
 WfcHj8OuOGJIA==
Message-ID: <sashiko-outbox-277890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 09/13] ice: create ACL entry
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-10-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-10-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:19:02 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: shared ACL HW prof_id clobbered by
  ice_flow_acl_set_xtrct_seq()
--

commit 9c15359ad80654bc82b22e2924e0fe3b79aa2155
Author: Real Valiquette <real.valiquette@intel.com>

ice: create ACL entry

This patch adds software formatting for ACL flow entries and actions, and
programs the hardware ACL profile extraction sequence and PF scenario
association.

> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethe=
rnet/intel/ice/ice_flow.c
> index 9047860f1be04..1ba284f6a5552 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c

[ ... ]

> +static int ice_flow_acl_set_xtrct_seq(struct ice_hw *hw,
> +				      struct ice_flow_prof *prof)
> +{
> +	struct ice_aqc_acl_prof_generic_frmt buf =3D {};
> +	struct ice_flow_fld_info *info;
> +	u8 prof_id =3D 0;
> +	int err;
> +
> +	err =3D ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
> +	if (err)
> +		return err;
> +
> +	/* ACL HW profile IDs are allocated as dedicated resources, so this
> +	 * PF is the only legitimate user of prof_id. Any other PF's scenario
> +	 * slot still set in the profile is stale (e.g. left behind when that
> +	 * PF was reset and FW released the ID) and the extraction sequence
> +	 * may describe that PF's old layout, so always program this
> +	 * profile's extraction sequence and invalidate all other slots.
> +	 * Hold the change lock so this does not interleave with a sibling
> +	 * PF's query-modify-program of the same device-wide table entry.
> +	 */

[ ... ]

> +	memset(&buf.pf_scenario_num[0], ICE_ACL_INVALID_SCEN,
> +	       ICE_AQC_ACL_PROF_PF_SCEN_NUM_ELEMS);
> +
> +	/* Update the current PF */
> +	buf.pf_scenario_num[hw->pf_id] =3D (u8)prof->cfg.scen->id;
> +	err =3D ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);

[Severity: Medium]
Can prof_id actually be shared across PFs here, causing this memset() to
clobber sibling PFs' scenario slots?

ice_add_prof() calls ice_find_prof_id_with_mask() before ice_alloc_prof_id(=
),
and only ICE_BLK_FD is excluded from profile reuse:

drivers/net/ethernet/intel/ice/ice_flex_pipe.c:ice_find_prof_id_with_mask()=
 {
    ...
	if (blk =3D=3D ICE_BLK_FD)
		return -ENOENT;
    ...
}

For ICE_BLK_ACL, ice_fill_tbl() populates hw->blk[ICE_BLK_ACL].es.t from
the DDP package's ICE_SID_FLD_VEC_ACL section identically on every PF.  If
an ACL profile matches one of those preloaded entries, ice_add_prof() reuses
that prof_id instead of allocating a dedicated one, so invalidating all
other slots in buf.pf_scenario_num[] breaks active ACL rules on sibling PFs.

On teardown, ice_flow_rem_prof_sync() also calls ice_flow_acl_disassoc_scen=
()
before ice_rem_prof() checks es.ref_count[prof_id], clearing the PF's
scenario slot while another profile on the same PF still shares prof_id.
When es.ref_count[prof_id] drops to zero on a DDP-reused ID,
ice_prof_dec_ref() then zeroes es.t and calls ice_free_prof_id() on an ID
that was never allocated.

Excluding ICE_BLK_ACL alongside ICE_BLK_FD in ice_find_prof_id_with_mask()
would ensure every ACL profile gets a dedicated HW profile ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D9
