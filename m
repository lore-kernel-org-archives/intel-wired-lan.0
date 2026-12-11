Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7305606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 19:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hCM6wj5D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEmcQ9ZT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6DDA80CDA;
	Fri, 11 Dec 2026 19:17:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KsVxkJb4Vosu; Fri, 11 Dec 2026 19:17:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C56E580E4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797016652;
	b=lxBobD+YDKE9m1ivIMTtFoJvUktH8toKEwGAp8sZf55yT3Cn2MQ/6rMAHAc6s2tBtLmP
	 yVjijWkwxTSA+oP5GV57ybrkI/SyePtmc3s4P0tFIc8Sz+4ns5dAXmAdK1XgnWthCXB9R
	 NP1SKiRqIL4dMkRX2fV4ciQ+3NiIoR+eTIDyPOGo4s5HCxH+b3ZFPIQuhqUOWa4DVifc9
	 mduK3tN6sSB+r33I+ndk45ys+fdr5nEeluKkdnzr5c8LbJdQbXFOMsNrFKH9IBDkxGWbA
	 ujlVF6PmpCSY3cSArVa69AEoph6lDKgtaVw8Q+/F+VQuMJ8yNzsf7RgHTt4DeM/y/qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797016652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=eDhERb1Y68gcZiut+xmgd5wrku5ke2+GRG95gKbnx9E=;
	b=AgUDo/gwTn9xz2dVcZXjzmlS/jatHZ7wnaO7PRrWLv/0AnWVxrFGFjqT4c7el4c8tjtz
	 E5yezYj3zQsBUt2ZTlcg8szmidJQIpXPYMbh80Jz1Lx7SpjAHi273VR4ayjpo/GdSAefU
	 Q420ra4EdCusyyOJn2QoQKCbVIvqeykdi/jm29fWwV+CIwkN3XKu3jhc55wDfDhbhaJwr
	 ATRzfhTT9X8ySvDSJleAyaArX1inwpJLxCwzS+DrPyJAING138akl9zoIvk8J+5b/Afe/
	 QE74YfVKSU3itddBKUwubVxofVM6SChTr71W70K5t1qZvoIA4ZNLosK0c/gh8tf8qAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797016652;
	bh=eDhERb1Y68gcZiut+xmgd5wrku5ke2+GRG95gKbnx9E=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=hCM6wj5DjgPJ7jsvxvq75nblwhdKb54uZRuHF7AD/hfJ2xWpXsSFklrlL8wrdQrON
	 E1UPwCKKtYYSu+bHA6SZLeW+Qc34j0t542EeBkYFKN9zsByszEa5EnanDbdTkPxlVy
	 4nIFJTorUe+Gnj4ewZDxQQW1PtfnKAIeDFsgRT8Th9HCz9DUvB18+W2z+HOLOCLScT
	 uP1bzubHPfvJlmdBk1FvNWmvoNXqymWcZjNEe6nQhxu8yWyhrBzVcV/nH9Dfa20uh/
	 KvptO+6QSQAKfIM2fLgEe4TZT1DPKUfLuSPSNYHAnky4P+UN6zDvQXd23VhBPUICbh
	 pZXQmRKaSxjuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C56E580E4A;
	Fri, 11 Dec 2026 19:17:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C3BE5F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:17:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B53D940199
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:17:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SYLKcR5vL5oR for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 19:17:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D0E3940111
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VEmcQ9ZT
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D0E3940111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:17:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95B644583F;
 Fri, 11 Dec 2026 19:17:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C901F01563;
 Fri, 11 Dec 2026 19:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797016649;
 bh=eDhERb1Y68gcZiut+xmgd5wrku5ke2+GRG95gKbnx9E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VEmcQ9ZTwa9FhNNGUzMmUAU0ELMUyFkmRnhD9+ZuNfB3b7n5KfCX7WRWelDelPvfR
 1MVL98w7xeD93oRO3LrNORSWNbOIT3t4OvgI6eiMzrVPSGnU+xYO2wsJmXnIhGdnUt
 yC6YPPbDdRnCZubhx6zVdPlM5MyNmmWYOypoJz8e0YsxXnSmZvZFJMZMOhBd7LOnNw
 bEOsjCsoautWrtAdkjQaCC6HP5I3+E/Yx0SHoZD9g6GRlz2u3Y9gPs55Tn1ctSpOc0
 TpXQPk/fmkeMICepn0QDXJizdUcVskMnHcPt26OIZbxfkUtKtU0jzZK66WeBFxAdMT
 peC+ORXObA2hA==
Message-ID: <sashiko-outbox-264389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
To: "Craig I. Hagan" <hagan@amazon.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211190557.24688-1-hagan@amazon.com>
References: <20261119221548.10466-1-hagan@amazon.com>
 <sashiko-outbox-226237@kernel.org>
 <20261211190557.24688-1-hagan@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:17:29 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] e1000e: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] e1000e: commit subject and description factually contradict
  the diff
- [Low] e1000e: missing Fixes trailer for adapter->flags race fix
--

commit 22aa97b1d578b3fbac6a79e68d8927dfa1c4110f
Author: Craig I. Hagan <hagan@amazon.com>

> e1000e: fix link stuck at 10 Mb/s after DMoff exit
>
> On Fri, 20 Nov 2026 22:15:58 +0000, sashiko-bot@kernel.org wrote:
> > [Severity: High]
> > This problem wasn't introduced by this patch, but can unlocked updates =
to
> > adapter->flags in e1000_intr_msi() and e1000_watchdog_task() cause a da=
ta
> > race [1]?
> [...]
> > [1] https://sashiko.dev/#/bug/linux-63b75aa0-7ff8-4f26-8fdb-d0ecb891cbfa
>
> Sashiko,
>
> Apologies for the delay. The two writes in that condition are both under
> FLAG_RX_NEEDS_RESTART, which only e1000_es2_info (80003ES2LAN) sets.
> On I219 the interrupt handlers do not write adapter->flags and
> e1000e_enable_receives() does not clear FLAG_RESTART_NOW, so it cannot
> occur on the hardware this patch is for. This patch adds mac.dmoff_at_lsc
> and does not touch adapter->flags.
>
> For 80003ES2LAN, one way to address this may be to move the flag into
> adapter->state, which is already updated with atomic bitops, as in the
> diff below. e1000e_enable_receives() clears the bit before it re-enables
> receives, so an interrupt that lands in between leaves the bit set and the
> watchdog still schedules the reset.
>
> Unfortunately, I can't test this. The only hardware I have is I219,
> where these paths don't run. Someone who can test it on an
> 80003ES2LAN should take it from here, unless people are willing
> to risk a compile only change. I am happy to coordinate if someone
> has the ability to test.
>
> Craig

[Severity: High]
This commit is missing a Signed-off-by trailer. Per
Documentation/process/submitting-patches.rst, a valid Signed-off-by tag
is required before a patch can be merged.

[Severity: Medium]
Do the commit subject and body match the diff?

The subject describes fixing a 10 Mb/s link issue after DMoff exit and the
body says the patch adds mac.dmoff_at_lsc without touching adapter->flags.
The diff instead moves FLAG_RESTART_NOW from adapter->flags into
adapter->state as __E1000_RESTART_NOW using atomic bitops.

[Severity: Low]
This looks like a standalone fix for the concurrent adapter->flags data
race between interrupt handlers and e1000e_enable_receives() on
80003ES2LAN.  Should this include:

  Fixes: 318a94d68979 ("e1000e: reorganize PHY and flow control interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211190557.2468=
8-1-hagan@amazon.com?part=3D1
