Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E288B606A339
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wZodeiyX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POJoezP8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC5C4813F5;
	Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xkT9AZO7960S; Fri, 18 Dec 2026 14:41:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A85C781E51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604916;
	b=Lb6WryPmRCJDSG4tLxoTP9Zbp73qMOnWqZFzYhA/LfngVnbCYN3F/b5QINYCDxrH82ku
	 7q0wRrd+ltAtzcnWwAP/LUPCLRK+m0BiZFvIS4824lMuTOIJptXQhpea0osc0AaOyol3k
	 vG8aqheuUbuSd2+VgNyulirZk01gJBhgJmz7fCyEb6lDKJHou399h6PXWjjMow9s5Fbs2
	 axU14tCLlanmmLt9rtG8R5Mn+MSxAVNyFSJEnoyuXlgDou45rVUzMV3Z+nWFPIKfZzVk9
	 JwttcDXcD70oqCUb5KrWumnD3IDy1pwvDA7zmP8Z8VJYiqfYzOEdHFvn/r3A5PTtTjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=I5ggXZOjl6ZRuou04Fi157Uy+uj2xrvHDtdcqxq8p7U=;
	b=jFBDmciwLyZBkmzAJK07/Fo6/ZeMMEBM5R5XQ8qrHlO1/bULd8xe/quOWcw7bI8wUXEJ
	 STuiQDeJcnHoMrWc2M5LvGTCo3kb6TCnmSe91cyvP2NjoY+bBzw5vjZLGkqSDDacTw0mT
	 uGwvoHZdLEPn7hbG67SF4CIINcjH5YIwWlRe7IFAOarDkwrnyFCZc1NnN1YXnn8WPKFbn
	 JBR/A4crDomHKcuUnQgs4vyQ0QZQdMllXxI5N+5kMsN5mc8OZBYV9/m9L5eSe3/+28u3x
	 sbr8gqPwS7SFzcL7jVnt7w1yshuCwL8YXAe3P3Iax1KcsnoqtOUck+ClFpuooI+Ry4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797604916;
	bh=I5ggXZOjl6ZRuou04Fi157Uy+uj2xrvHDtdcqxq8p7U=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=wZodeiyXVYvKMPrmTnrzH9gpQaoSe4GqFirIVGx2vtAxdbpVFISYN0u11B9cQLFoB
	 /CqUshNWNo3/wZ0YCUb90L+oUe58NmLtm7f6/QXzrjPuzHwD99rK1A5GVu9NEN3a+n
	 9oMCY0VaKAsFs8mZWmGthsOtaEjqmiYCYnwzkBpnlkxN3tBCdxVO08kwzQWtXf/YCE
	 CHMxGncVoMtHsm1gCuq2tpiIJDB4+52TPT9gu7F9Hi8lpauVvAqcJ8zE2MRdpwRFxN
	 TjaG466+42WKRuMMFsrcvlhvfYQXRaEoSZMx7EcfZO7cHnb7pY3G+dkxoJsXUcaXiE
	 XAjW/iFa/OY3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A85C781E51;
	Fri, 18 Dec 2026 14:41:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C4863D7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B5F82402CB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9buYBJGdXdN for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A88B440128
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=POJoezP8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A88B440128
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6288B60600;
 Fri, 18 Dec 2026 14:41:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076DE1F000DB;
 Fri, 18 Dec 2026 14:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797604911;
 bh=I5ggXZOjl6ZRuou04Fi157Uy+uj2xrvHDtdcqxq8p7U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=POJoezP8CWo8r25nFCKULVMT2bYHj2yuhVe6KaxxLAVy9tMOGWDHsjBp0Up0UCCDO
 CuyfO/7flY4SOIPlU/i+5hvyxbcviY1MhiJf5VadAesYneahQygF9rh0OghnW4r4Qn
 aywWb0BJA3JRtADiA+POhHnn2Z8+9UCB1QsONsCJkI/D16rvf1TQQD1KSfNvZlXcPf
 8XnOmscCveYYEnUFVxg+M8+f0qYe/nqFD2wZx7D/5b9409fmx2fRby9e9oHrSut0zI
 WOvJog/tkIO/3nXovtDmsMBonXx9E+x4FErdBH5mU/HoSJvSDxMG9mdSa3H6lNApGj
 Ls4NHfIA/iJTg==
Message-ID: <sashiko-outbox-277951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH iwl-net 1/2] igb: remove the MAC filters of a VF
 when the VF is reset
To: faycalbaklouti <uugzozefng@proton.me>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179751846180.2053091.6310825663826132360@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
 <179751846180.2053091.6310825663826132360@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:41:50 +0000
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] igb: missing mandatory Signed-off-by trailer in commit message
--

commit ec86b96a2849a0db6060f118b636a4a097c6fcd3
Author: faycalbaklouti <uugzozefng@proton.me>

> igb: remove the MAC filters of a VF when the VF is reset
>
> A VF can ask the PF for extra unicast MAC filters. When the VF is reset,
> the PF resets the VLAN and multicast filters of the VF but keeps its
> extra unicast filters. They stay in the receive address registers while
> the VF is down, after its driver is unbound and after a function level
> reset. They also keep their slots in the list that all VFs share. When
> another driver binds the VF, possibly in another guest, it receives
> frames for addresses it never asked for.
>
> Remove the filters in igb_vf_reset(), as ixgbe_vf_reset_event() does.
> igbvf adds its filters again each time it comes up, as it does for its
> multicast addresses.
>
> The PF rejects filter requests from an untrusted VF whose MAC the host
> has set. Such a VF can still hold filters that it added while it was
> trusted, or before the host set its MAC. It now loses them at its next
> reset and can't add them again.
>
> An AI code review found this. AI tools wrote this patch, the test
> scripts and this message, and ran the tests. The tests confirmed the
> bug on an unmodified kernel, without error injection, on the 82576 that
> QEMU 8.2.2 emulates (-device igb). A filter that a VF had added stayed
> in the receive address registers after the VF went down, after unbind
> and after an FLR. With the VF passed through to a KVM guest, the next
> guest given the same VF got the frames meant for the previous guest's
> filters. With this patch the filters were gone in each case, and a VF
> that went down and up had its filters again. No kernel selftest was
> run, because none covers igb SR-IOV. Not tested on real hardware.
>
> Fixes: 4827cc37796a ("igb/igbvf: Add VF MAC filter request capabilities")

[Severity: High]
This commit is missing a Signed-off-by trailer.  Per
Documentation/process/submitting-patches.rst, every Linux kernel patch
requires a valid Signed-off-by line from a human contributor certifying the
Developer's Certificate of Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179751846180.205309=
1.14346563811317698271@proton.me?part=3D1
