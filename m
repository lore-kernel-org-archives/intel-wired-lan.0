Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDA3606A68A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 04:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4wol+ulg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/3vfq1n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 841A3810D7;
	Fri, 11 Dec 2026 04:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m72WAVi1M0CZ; Fri, 11 Dec 2026 04:20:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4C0C810CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796962821;
	b=Wta6BPOIxgym+LbbyIUyre7gRnDXY0rnoiY8fyeXyutVViDxtrawy4dU7HKHjzWpdmgk
	 UWe2qis+bq05kpPkkt7RPvRLbsczZJ9jssGSEoRj1daFB6JpLWWxfJzRGyht17WCA71BL
	 +2EHnfi+bjDUv+6ZSQS1y8ES0kFpF6JOqlkmeDzgL0IfD7EtEG+WTaoCutH5TyPx6UEqK
	 D1Mg5GmOMkUilMuI+wlyyXajyb0NANvWdsCR6HLJPA6YhjwazTo1QCBWba6AnS0gpwDjK
	 lTNCJ5nhLnm/CCAFIWGhKhHx6HexCoR/A6g9I1jTu3ywvNInX/hQK50yl9/1T3XIrTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796962821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CA91h+RYrhGywzFsanH0umTyX+FqGaxc8+Dewn+1uPM=;
	b=Ksv4oikmbI4d8uaMQ/Abkp+RyDCg9Dwax6H8xDFIgLqG8wlFpikCs3NQ8qDIizfDhVQM
	 GwSkB7hI3OWoIXegy3acsDoxniTT3/ytEdFI2gtXQzawYpJ2w3U2nMSprhge13t6i+G0g
	 A2ECNZUPT6RvMQo2gt6tpLsRWaOKjat/G80sy5rFltK2MgvjDrUAu5963o/kHg3nZ2gTt
	 07Fjuhz5S5PRYarh1q8W1z/6Z2zds7KfGSI3aKqmXuyWc6gqvkWMo7ERlk2YxGrm1da3N
	 K/xIXpBWyhsUuMwZaJ0D7rWnDFZSngrbrtqNoz+PBoyAN6CSIoYLyTULNI7kt9AWUwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796962821;
	bh=CA91h+RYrhGywzFsanH0umTyX+FqGaxc8+Dewn+1uPM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4wol+ulgttwBNkh3cSianDvkEQ49QhuZ9dzq9LZNfja46a4nIqKNhEYSa6gxCJDIv
	 OCvhoJd0XQdvCJ/O1ckE+c+MjVv/Zy92DDdSMnQLczcz6yRj7eAM4V8WNnlG+0PuJb
	 lTFMLawp6sJZGQ2Wrp/1tD5vy4quyi6ZEQRaMwNw5u8KXiPEJcVXdnNp1Lt4HAeQ7A
	 bu5e0oY/9A1F8uH/qPJoF9z5IBVt+bI1J+vnLWDkITcU4qeBn/jscWhIxenFNvTINy
	 9YmYVtZ4yHpBSt4+UXy3IrB/mi5kPBvz3k5Y8hO7deebIIpwruZ9m77JLiH9laBgcZ
	 qT6Y0yy03avuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4C0C810CC;
	Fri, 11 Dec 2026 04:20:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 45E88778
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:20:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 380BA60671
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JA9F3CAEObcP for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 56DD960670
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=a/3vfq1n
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 56DD960670
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4336B43927;
 Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2654E1F0092B;
 Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796962818;
 bh=CA91h+RYrhGywzFsanH0umTyX+FqGaxc8+Dewn+1uPM=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=a/3vfq1nJEB3jA/7AVVozJ7ng73JhHku9wCUlbfyrzfMD57BtDbJGLx9mPsYHqNik
 R6q6YGCRQJU2INKBBqjLSz4eYrtDYDn8CvlcPq6HzPzSduNuKrLTIiiopT0HTNAry/
 fQJRWu7MtnpkuK2+MAswpBNsQjCIC2GhDtTKcS+vg3zCpGagEORhRGpT74hRI+Nx51
 7Kep8rnd7N5fAhZ0DGvdFFyvCKkw9XOizl4Z2hhZKqlIRnZSziIV4F89MXWfadeGpb
 hqwEhoZ8ca5BaAlsl0r8gxqt9EicfVUZMz71r9k5ay4FLKLNRS5Mf9czZM8+5hIXBC
 LEtoUzUx2yEwg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1C9CF3803221; Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179696281665.4064330.3490795674349542054.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:16 +0000
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
In-Reply-To: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
To: =?utf-8?q?Choini=C3=A8re=2C_Vincent_=3Cchoiniere=2Evincent=40hydroquebec=2Ec?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
 =?utf-8?q?om=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, horms@kernel.org, mfleming@cloudflare.com,
 aleksandr.loktionov@intel.com, stable@vger.kernel.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 16:54:11 -0500 you wrote:
> From: Vincent Choiniere <choiniere.vincent@hydroquebec.com>
> 
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> [...]

Here is the summary with links:
  - [net,v5] ice: fix Tx hang dump using stale tx_buf[0].skb
    https://git.kernel.org/netdev/net-next/c/bfa7e6ad25ac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


