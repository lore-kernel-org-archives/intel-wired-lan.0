Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13540606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A2z8eGyH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6XWCdtu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3B67813F5;
	Tue, 15 Dec 2026 19:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aJ_8oKDWBfZd; Tue, 15 Dec 2026 19:31:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 15CB381F4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363078;
	b=ThIMWz6IaT4Q3ekwAJfLidOQz5PLJrJiHg6Q4zlIJl+uZZEbXJLkHefzFiujlqMDLP5e
	 cgwJ8bCDu/Rwck6l8i0UuNwW6GD2sI5LEhzPZIZOBBf0yUSfkiAwjg56mftA7TgT1pRW6
	 c8th5UOfq++kWiUcmLWQ7t5j4e2jJZjFyLrBO1dIBQGHkI7mgTAq1cpJoY01a9RS9aDbL
	 caQ0laVg3HIyU42XhRnQNeRaQFiNQqjnwUvPkOsq4ETDZurdAesbdwK0ytO9/LWDGHDgV
	 /9uEsxyaJpwqan5pwy2AG9fSy89yqa3udl0N/bAFhBixjItcNzkl++Z7KjM3+uArfAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=1JdYsZ3to6/HRlabe4LiMakFOMtwQTUH/ehC0EklFgs=;
	b=OQ5rcz42+nCmOOWSOROeqb7hFhoeVgXRMnHOcuKAXYvdf7de/9Tg7CnnJszHps3fusJT
	 aUD5Ue+d19WJlHWbNCc9vr9/XXfShJo5jKkP8tHyYuZvCQ5n4yw8/Q/FjKF29kmUQ3EHm
	 nEf4g5r/Boa4FPDA+9EJ6NkzX7sRTbwDV7MOsd9gF0AvBC2qw90plALYt/QO1F8JBd5El
	 80IISJwZWhL/C2h+iX9oreIXD9/1pezTMN3rT+wp7Y1lgL10t06UaYuctFpm9pWtrU96e
	 Rc0eO0LfPV2HDpYghViq1Cjcif39fQemKiMr9Z3/Qfn3Q59VQnrP8M7KJdQGvSD02Bw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6XWCdtu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363078;
	bh=1JdYsZ3to6/HRlabe4LiMakFOMtwQTUH/ehC0EklFgs=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=A2z8eGyHeKi4zcC/nQ4zGVH3q7/Z/vlLsdB3NL6lLUJlpuZva0fNiBv4J3d0V2tf3
	 Sju6Goiq0q4u8MBX0sbKykvIkIlLFkZjTU5yYKeUxwZNriZGGjWZXn91ObmR0MHb2r
	 A2a9auEzJrWWjPxIM01f5eB5F9J/UqBVSaBCfRIg1ws5eZXGqalvlvXlxJrQXp8eGF
	 S8DAvizycWNAgcP5wwZ3gwDFtocDScW13D1q+Fgzx+/bvvG+oyBPVL3irPncaQpF/Y
	 aUvQM3A17ImOZDYO6ufGqeOLdO5SbJbzfKEuGpeA1ZuGOPrrnQ6XqyZ96shbdawZHO
	 Da8HFT94uteQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 15CB381F4E;
	Tue, 15 Dec 2026 19:31:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 17E02105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:31:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F259781F4E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:31:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LH7rrpdctAoK for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 15A16813F5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=f6XWCdtu
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15A16813F5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:31:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CA69A42148;
 Tue, 15 Dec 2026 19:31:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991331F00936;
 Tue, 15 Dec 2026 19:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363074;
 bh=1JdYsZ3to6/HRlabe4LiMakFOMtwQTUH/ehC0EklFgs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=f6XWCdtuPRBKmgcETqKmh3Ir+it/WGt5GNGxRsu1gO5rBQ09sKSdQJcDoc9ZbapVi
 ArtqlC9NlEZLamKYQcH/ToABSHdMVv/opNvWb25w7b8VV7aXgsiFdcZi2nXsjEVHhu
 8JDPwCRr+D9jrr6LOhbSi0PQ7joSzqdW7wNOfv3XF1Wff27/z65jFQwCfUMbCqIFI2
 ZL1kP4ZNCf5R3wT4+qsrin8v2gR3NTBOBnajwKvg+1sYJjVw763Q02ltV8fEGCwzAJ
 HTiWlk0p9PPPN89bXewvLWcQ0m5not82hvVhnwtblnK9GbHwGxlhSQTwZ4/F0nMW6B
 JVJPXSDmaC5Vw==
Message-ID: <sashiko-outbox-271339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 04/13] ice: initialize ACL table
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-5-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-5-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:31:14 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ice: ice_acl_create_tbl() silently triples requested
  entry_act_pairs
- [Low] ice: incomplete firmware response validation in
  ice_acl_create_tbl()
--

commit 9584d6cdcb887efbfc9707c4a1dcb5a20e89afcc
Author: Real Valiquette <real.valiquette@intel.com>

ice: initialize ACL table

This commit adds ACL table structures, AdminQ commands, and hardware
table allocation and initialization to the ice driver.

> diff --git a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c b/drivers/net/=
ethernet/intel/ice/ice_acl_ctrl.c
> new file mode 100644
> index 0000000000000..9a64b3949f215
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
> @@ -0,0 +1,339 @@

[ ... ]

> +int ice_acl_create_tbl(struct ice_hw *hw, struct ice_acl_tbl_params *par=
ams)
> +{

[ ... ]

> +	if (params->entry_act_pairs < width / ICE_AQC_ACL_KEY_WIDTH_BYTES)
> +		params->entry_act_pairs =3D width / ICE_AQC_ACL_KEY_WIDTH_BYTES;
> +
> +	if (params->entry_act_pairs > ICE_AQC_TBL_MAX_ACTION_PAIRS)
> +		params->entry_act_pairs =3D ICE_AQC_TBL_MAX_ACTION_PAIRS;

[Severity: Medium]
Should ice_acl_create_tbl() unconditionally raise entry_act_pairs to
width / ICE_AQC_ACL_KEY_WIDTH_BYTES?

ice_acl_create_hw() requests a 15-byte (3-TCAM) table with
params.entry_act_pairs =3D 1, which this silently overrides to 3.  Neither
ice_aq_alloc_acl_tbl() nor ice_acl_divide_act_mems_to_tcams() requires one
action-memory bank per cascaded TCAM, and this function itself caps
entry_act_pairs at ICE_AQC_TBL_MAX_ACTION_PAIRS (4) even for wider tables.

Allocating 3 banks instead of 1 consumes triple the device-wide action
memory per PF and adds 1,024 extra synchronous ice_aq_program_actpair()
AdminQ calls per PF in ice_acl_init_tbl() at full depth (512 at half
depth) on every probe or reload.

[ ... ]

> +	/* Sanity check the TCAM/entry range returned by firmware */
> +	if (resp_buf->ops.table.first_tcam > resp_buf->ops.table.last_tcam ||
> +	    resp_buf->ops.table.last_tcam >=3D ICE_AQC_ACL_SLICES ||
> +	    le16_to_cpu(resp_buf->first_entry) >
> +	    le16_to_cpu(resp_buf->last_entry) ||
> +	    le16_to_cpu(resp_buf->last_entry) >=3D ICE_AQC_ACL_TCAM_DEPTH ||
> +	    !IS_ALIGNED(le16_to_cpu(resp_buf->first_entry),
> +			ICE_ACL_ENTRY_ALLOC_UNIT) ||
> +	    !IS_ALIGNED(le16_to_cpu(resp_buf->last_entry) + 1,
> +			ICE_ACL_ENTRY_ALLOC_UNIT)) {
> +		dev_err(ice_hw_to_dev(hw),
> +			"ACL table allocation returned invalid TCAM range\n");
> +		err =3D -EIO;
> +		goto err_dealloc_tbl;
> +	}

[Severity: Low]
Should this sanity check also verify that the returned TCAM slice count,
entry window, and valid act_mem[] count match the requested table
dimensions?

ice_acl_divide_act_mems_to_tcams() loops stack_level * num_cscd times,
incrementing tcam_idx from tbl->first_tcam without checking last_tcam.
If firmware returns fewer slices than requested (e.g. slices 14..15 for
a 3-slice table), member_of_tcam is set to 16 (>=3D ICE_AQC_ACL_SLICES).

If firmware returns more valid act_mem[] entries than requested, the
trailing entries stay at their zero-initialized member_of_tcam =3D=3D 0 even
when first_tcam > 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D4
