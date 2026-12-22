Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ECB606A334
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 14:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sENIRXn+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXahiBmE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F5A780B7D;
	Tue, 22 Dec 2026 14:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5G1IEJyWIbKP; Tue, 22 Dec 2026 14:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B05880DEB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797948197;
	b=rPBq3UjGkfhRhmrb8VCWc2WtdvF8MOpVlk58lSZSwncuNpEtExOcQdmgsYVtQ3hva3vg
	 1ZOlJPRrv4OiJpICOJnZrjz/L3/LDcAenoq7iPt2VHFjSJ+MtMm52K3y4tFuIloEgGg4K
	 x5XwPQxJZG/IqD1ywy+LbQsi2w5Vb7eiTErrn/amFkSdVpM/Q1jZyBrLE9KG5xo0F6Szn
	 N9xkjpMpGWw/D+voLi1o1WaBPWTNP1sagcgZdXk2AFIx3ARJRXOhebN6mPgW7QQvIt3Nd
	 QMF6YmlHd/TPq7JAibKH6kip8GrHgRAWZaqwqW2CzK9ienbIs6M5h/tsEHFZYDHWVrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=iAxrSbkpwyaqkZ0MS5hKyBN3XXwukXMwlQ9R0Tj/Bus=;
	b=rz6TFhPXyIkyWuCLQtP0Mu8Aai96NQ2DLXxxUAXkUdHUn28/dHoMlknTcYbI5djeoLxj
	 QaNcgw/8uQHkR6v/gPydHLx2SDSnL8Jwb2hZqjsClw0Y7zqMSzHQhizAXVRBlg9Rh29P9
	 GFgQkwPDt+uyoIsVo+14x7Qt4gn4qr/QPm9jl6+/g0QUr4lMJIUBgdRjbe2C9RDUmPcoq
	 ExkE4xwfbAoxPu8pkeuvbQxw2jVfDL6y97PLK1yPa5iT1iesqzzrcVrN4uRl08XFrl2sT
	 g0q05U60z95VNoy7wOyH9MWdPZ5mlcl80WQp8kpBigrkEinfxmgzx3d4gCTxc2BzFzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXahiBmE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797948197;
	bh=iAxrSbkpwyaqkZ0MS5hKyBN3XXwukXMwlQ9R0Tj/Bus=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sENIRXn+3qf6xQXdUtpAaeI7uOPpJdjabXEjEfWnbHVMq6Gyu31Co0o+KtNK64Nan
	 pBs8nqiMDz/HYLHXKwEj9Oyu5FTEMEQAdlUL0WewVwbfP+bg+rlcBaRxOWYbZTbY6R
	 h3ixkKPAl9S0ODEPamxqH0cyt06vf+aO4821SKjVtrcz8YFkPIokq6sC1/GI+ULFHW
	 O7osO055VUJd+ka8uMWdeg0ORgV7R9BUPb26Dqx2tFr82cO741gLEwEJSeLgSS8+ia
	 rlRZdcvPl5SC+Rn1C9+kyx0Vn6DLKio3Vw+NYFDBDaaBBg1ifK/27Ymqg6K01asfty
	 9F7ufNd8BWHgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B05880DEB;
	Tue, 22 Dec 2026 14:03:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 882A1105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:03:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6E22380B7D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id onc_osR7haCS for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 14:03:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C08D80A96
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SXahiBmE
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C08D80A96
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:03:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 06149605F5;
 Tue, 22 Dec 2026 14:03:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCEA1F000D9;
 Tue, 22 Dec 2026 14:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948192;
 bh=iAxrSbkpwyaqkZ0MS5hKyBN3XXwukXMwlQ9R0Tj/Bus=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SXahiBmEqcXIf+OdFV/1mItOiBhigm7gtvWiKs0dPscDG3X2A+rfwTAqqbwBxs7+X
 mhrpfT/wOjBJ3opkNWNo/ouhhVDmKQ/wWEMh86oqiHOEVaNgFxbHTJTPNWkoWLgEsQ
 vJs/yYON1cv3nLI4cZA68HRD2afBLibuvOS6ITVD6ShmXA5CBbJTXBEnmRKy3Oa1uQ
 PxZUyo1Hc2BxzTZjB2u0+qhCTpdD4hDzrnR19yR8yV3g+7Tru5r0q5/aoEex4Jpa8M
 li0tgODKkggRAXeGkkAZL/+wQ25JXyowphu2OxhDLMN79mRmY/IlXkaXrUF1brlXYF
 PT/JChqKEZYjg==
Message-ID: <sashiko-outbox-284439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] i40e: five small bugs in failure paths (with fixes)
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <CANY+HFd+i-7Hi8h=VQ2Utei3JbXvdoA0GUwyEE9Xzd40eA11yg@mail.gmail.com>
References: <CANY+HFd+i-7Hi8h=VQ2Utei3JbXvdoA0GUwyEE9Xzd40eA11yg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:03:12 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] i40e: missing mandatory Signed-off-by trailer in commit message
- [Low] i40e: five unrelated fixes bundled with incomplete commit
  summary
- [Low] i40e: missing Fixes trailers for five standalone bug fixes
--

commit 5215d5f8ab09bed9e80c914519acd882d97f8d20
Author: James Widner <jameswidner2@gmail.com>

> i40e: five small bugs in failure paths (with fixes)
>
> Hello,
>
> I found five small, independent bugs in the i40e driver. Each is in a
> failure path: a firmware command or a setup step fails. In four of the fi=
ve
> the driver is then left with state that does not match what happened; in
> the fifth the VF is told a failed delete succeeded.
>
>   - Patch 1: when Suspend Port Tx fails during a DCB reconfiguration, the
>     port suspended bit stays set, also across the PF reset the failure
>     requests.
>   - Patch 2: when macvlan offload setup fails part of the way, the rings
>     keep pointers to the channels the error path frees.
>   - Patch 3: when a rejected SCTPv6 Flow Director filter is removed, the
>     UDPv6 counter is decremented instead of the SCTPv6 one.
>   - Patch 4: when the delete of a VF cloud filter fails, the VF is told
>     that it succeeded.
>   - Patch 5: when the firmware update for VF spoof checking fails, the
>     cached setting has already been changed.
>
> The attached report explains each one, the affected paths, and what was
> tested: KUnit runs of the driver's own functions in an x86_64 QEMU guest
> with KASAN, W=3D1 builds, and checkpatch --strict. Nothing was run on har=
dware
> or with real firmware. The attached diff is the proposed fix for review; =
it
> is not a DCO-signed formal patch.
>
> I would appreciate your assessment. Please retain reporter attribution to
> me in any resulting commit.
>
> This finding was researched and validated with substantial assistance from
> LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic, Claude
> Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission and take
> responsibility for it.
>
> Thanks,
> -JWW
>
> Attachments:
>   I40E-FIVE-FIXES-REPORT.pdf
>   PROPOSED-FIX.diff

[Severity: High]
This commit is missing a Signed-off-by trailer.  Per
Documentation/process/submitting-patches.rst, a valid Signed-off-by line
attesting to the Developer's Certificate of Origin is required before any
patch can be accepted into the kernel tree.

[Severity: Low]
This bundles five independent bug fixes across unrelated i40e paths into a
single commit and formats the commit message as a cover letter referencing
external attachments.  Splitting these into five self-contained patches with
one logical change per commit allows independent bisection, reversion, and
stable backporting.

Also, the Patch 1 summary only mentions clearing __I40E_PORT_SUSPENDED and
omits two other behavioral changes in the diff: saving and restoring
I40E_FLAG_DCB_ENA on i40e_suspend_port_tx() failure, and moving PF reset
scheduling from i40e_suspend_port_tx() into i40e_hw_dcb_config().

[Severity: Low]
These are five standalone bug fixes, including a use-after-free on freed
macvlan channels in i40e_free_macvlan_channels() and a stuck
__I40E_PORT_SUSPENDED state across PF reset in i40e_hw_dcb_config().  Once
split into separate commits, each should carry its corresponding Fixes tag
for stable backport tracking:

  Patch 1 (i40e_suspend_port_tx() / i40e_hw_dcb_config()):
  Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based=
 DCB")

  Patch 2 (i40e_free_macvlan_channels()):
  Fixes: 1d8d80b4e4ff ("i40e: Add macvlan support on i40e")

  Patch 3 (i40e_delete_invalid_filter()):
  Fixes: efca91e89b67 ("i40e: Add flow director support for IPv6")

  Patch 4 (i40e_vc_del_cloud_filter()):
  Fixes: e284fc280473 ("i40e: Add and delete cloud filter")

  Patch 5 (i40e_ndo_set_vf_spoofchk()):
  Fixes: c674d1250bfc ("i40e: implement anti-spoofing for VFs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CANY+HFd+i-7Hi8h=3D=
VQ2Utei3JbXvdoA0GUwyEE9Xzd40eA11yg@mail.gmail.com?part=3D1
