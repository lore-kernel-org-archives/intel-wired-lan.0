Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78E0606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=an+uUpLN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7tJ34rp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A666782325;
	Fri, 18 Dec 2026 14:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MrbAh-TfMEj1; Fri, 18 Dec 2026 14:24:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D104B8233F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603846;
	b=LR+R8WAK3vRV+5EKXCRm8kRs6yiJwNONqW/zhS98xNWz2Q82On+fM/KF5p1qyO3Y/0qO
	 u01OopV+u7BdJYnA9biPXNpc+gHxU2Eye6/V8mFOoq6bppr+DajPJNWi3mVTh3hqdobH5
	 PiJVrQ4je/bhyhIiGmbnPJsnmcBx5vVq0teIu5gvKG7rrhofv0ZvbQA/LqRy8Qkut5ZeG
	 J7ypuZcdY7m4pL0wVseTJAmayq34vsgm4c5pQobcDsL3eFoG0HyUY6i9dUCX9gLlLmW6I
	 HYeJ6+oARnCH2wFYTE954tOfp+ceoXTj6bS5bu49fdRPA5JKqjR3u/Z+X99u40z2lrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=pDqbdnXSdrTmamb8Bx4lLVNOBf9D4HcgC8y7Zg36IiY=;
	b=NLR3Etv1HH8jW3+RBCWn3/G/5aq9sbkiF+zWYcrT5g3PwjwEIWhp3VYWNLTDzE1AhyhR
	 GGLEXa1h7TNdgMy1GYU9Boxfew2/4GWP04YTKUQNP60vQyHnyxmZEPtDBtXNlHLACL+ln
	 IeLrLFB4sqroh9bY9mAnYn2osot7KucKu4DLWIMSPA25tlbWLRvy4bIEpIbGY8WbE7sT3
	 qku1sOk6AQFItCVbMVHk/N0p76f270EdgJipTkG1ucAT7034HGKrPuvkLOIEJgSl/YUfL
	 Iv/IqbsQ8G6BtP3n/GSS6zAIdD9mYVw0Bd87KzsJxEWzRD2i1VftXNvrQ2NmH6rpuHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7tJ34rp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797603846;
	bh=pDqbdnXSdrTmamb8Bx4lLVNOBf9D4HcgC8y7Zg36IiY=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=an+uUpLNROwly/s7JvD0MUjyZH3sMUt/3CxsJGe9YZgjtmIdnrN3rcTmSjyMUN3v9
	 nk7tq6vMv/I6XMsLYiDw/WG+da/VrNTJuyiu75AQk7BwnSsuLtfU8i+fy3qaiNSUj/
	 m+bVGw4uf736Z50vzPtTE6Evfr/oO8t24BntxMbEYQSwNHUmXXPG2ZIufpyhCO6jKD
	 mbU+lqzlpMOOvLAfjIogvccfOgANGd1C55Iz8q/Q/YhFIwRsabdyq4Qnc6a+OfwLAe
	 saFfxkya2wlCviSKzuQSAFZjZt9lNen2NQBtBBow4rj1m7VAzI4kLyxHehEMzHzvg+
	 /S3n2V1sK7f/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D104B8233F;
	Fri, 18 Dec 2026 14:24:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0632D364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:24:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC8978233F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p644xp6mbm44 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:24:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF45B82325
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=n7tJ34rp
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DF45B82325
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:24:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D314062663;
 Fri, 18 Dec 2026 14:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798471F000DB;
 Fri, 18 Dec 2026 14:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603842;
 bh=pDqbdnXSdrTmamb8Bx4lLVNOBf9D4HcgC8y7Zg36IiY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n7tJ34rpecdBgCTg4yPkRGkIxzCQqf1EtwzHn9YCqFCDPicIyNt8gbyMY4Tibhl4T
 bkCSDpGILhh/oPQzTNT++OF1UwUOkJfgemvnerVKljklJLNWrp2wcY1ZBPyIGynh1Z
 7y/AeSWWvVi3S7jIMDL+5xsmcyuJn2lDmvz6Qr2GWonlBhl4qK5Az+JRiDrVkFAA44
 am3LNXamGidWWKNbLBr5lHXvoxxbIxhgCFwuRiug1jOh+q6FNLDg1KTRyTNzkmSg4L
 vYKrTds4ziGMa65eStxdc7scdX194OPpAqLaJWwdNzoPqEne0IwULlVh2Z0yOL4qvy
 5FH+mG3O9Yv1Q==
Message-ID: <sashiko-outbox-277909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 10/13] ice: program ACL entry
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-11-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-11-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:24:02 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ice: stacked TCAM slice misaddressing in ice_acl_add_entry() and
  helpers
- [Low] ice: stale act_buf reuse and unzeroed trailing banks in
  ice_acl_prog_act()
- [Low] ice: ice_acl_fltr_overlaps_acl() scans fdir_list_head with zero
  ACL rules
--

commit f400d128572883689cf9e372ace8bebdd3908b9c
Author: Real Valiquette <real.valiquette@intel.com>

ice: program ACL entry

This patch implements ACL entry programming, action updates, and removal,
along with overlap checks against Flow Director rules and teardown on reset
or unload.

> diff --git a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c b/drivers/net/=
ethernet/intel/ice/ice_acl_ctrl.c
> index a8c1fd1e30561..5acd262a96d24 100644
> --- a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
> +++ b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c

[ ... ]

> +	/* Determine number of cascaded TCAMs */
> +	num_cscd =3D DIV_ROUND_UP(scen->width, ICE_AQC_ACL_KEY_WIDTH_BYTES);
> +
> +	entry_tcam =3D ICE_ACL_TBL_TCAM_IDX(scen->start);
> +	idx =3D ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start + *entry_idx);

[Severity: Low]
Does this misaddress stacked TCAM slices when scen->start + *entry_idx
crosses ICE_AQC_ACL_TCAM_DEPTH?

ice_acl_set_scen_chnk_msk() advances tcam_idx by num_cscd whenever a
scenario wraps past ICE_AQC_ACL_TCAM_DEPTH entries, whereas
ice_acl_add_entry(), ice_acl_prog_act(), and ice_acl_rem_entry() all pin
entry_tcam to ICE_ACL_TBL_TCAM_IDX(scen->start) while wrapping idx modulo
ICE_AQC_ACL_TCAM_DEPTH.  For a stacked scenario, this would overwrite or
invalidate rows in stack level 0 instead of programming the higher stack
level and its action memory banks.

Advancing entry_tcam by ((ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start) +
entry_idx) / ICE_AQC_ACL_TCAM_DEPTH) * num_cscd in all three helpers would
match the stacked layout.

[ ... ]

> +int ice_acl_prog_act(struct ice_hw *hw, struct ice_acl_scen *scen,
> +		     struct ice_acl_act_entry *acts, u8 acts_cnt, u16 entry_idx)
> +{
> +	u8 entry_tcam, num_cscd, i, actx_idx =3D 0;
> +	struct ice_aqc_actpair act_buf =3D {};
> +	int err =3D 0;
> +	u16 idx;

[ ... ]

> +	for_each_set_bit(i, scen->act_mem_bitmap, ICE_AQC_MAX_ACTION_MEMORIES) {
> +		struct ice_acl_act_mem *mem =3D &hw->acl_tbl->act_mems[i];
> +
> +		if (actx_idx >=3D acts_cnt)
> +			break;
> +		if (mem->member_of_tcam >=3D entry_tcam &&
> +		    mem->member_of_tcam < entry_tcam + num_cscd) {
> +			memcpy(&act_buf.act[0], &acts[actx_idx],
> +			       sizeof(struct ice_acl_act_entry));
> +
> +			if (++actx_idx < acts_cnt) {
> +				memcpy(&act_buf.act[1], &acts[actx_idx],
> +				       sizeof(struct ice_acl_act_entry));
> +			}
> +
> +			err =3D ice_aq_program_actpair(hw, i, idx, &act_buf,
> +						     NULL);

[Severity: Low]
Can act_buf.act[1] leak a stale action from the previous bank into hardware
when programming multiple action memory banks?

act_buf is zero-initialized only once before the loop.  If acts_cnt is an
odd number greater than 2, the last bank overwrites act_buf.act[0] and
leaves the prior iteration's act_buf.act[1] intact instead of writing a
zeroed NOP action.

Separately, on an in-place action update where acts_cnt shrinks to fewer
action memory banks, breaking out of the loop at actx_idx >=3D acts_cnt
leaves the trailing action memory banks holding their old actions in
hardware instead of zeroing them.

> diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.c b/drivers/net/=
ethernet/intel/ice/ice_acl_main.c
> index 7cf9723297c6a..005586c8dbf7f 100644
> --- a/drivers/net/ethernet/intel/ice/ice_acl_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_acl_main.c

[ ... ]

> +bool ice_acl_fltr_overlaps_acl(struct ice_hw *hw, struct ice_ntuple_fltr=
 *input)
> +{
> +	struct ice_ntuple_fltr *rule;
> +
> +	list_for_each_entry(rule, &hw->fdir_list_head, fltr_node) {
> +		if (!rule->acl_fltr || rule->fltr_id =3D=3D input->fltr_id)
> +			continue;
> +
> +		if (ice_acl_rules_overlap(rule, input))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Can ice_acl_fltr_overlaps_acl() return early when
!hw->acl_fltr_cnt[input->flow_type]?

ice_add_ntuple_ethtool() calls this on every Flow Director rule insertion
while holding rtnl_lock and hw->fdir_fltr_lock.  Without an early check on
hw->acl_fltr_cnt[input->flow_type], it walks the entire hw->fdir_list_head
even when no ACL rules exist for that flow type (including all IPv6 and
Ether flows), adding an extra full-list scan per rule during bulk loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D10
