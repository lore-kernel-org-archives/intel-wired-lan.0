Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FFE606A334
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 23:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mpG8hypD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpkFolWP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D5EF80DCB;
	Tue, 22 Dec 2026 23:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bdMUkWX_zk10; Tue, 22 Dec 2026 23:20:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C364B80DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797981614;
	b=QSrJBJBDNm8E1nYQm2ycVaMTJeqUYlx60bdxpPQaONLlvJeauVnlODiM+XbNxSH2nyfe
	 OKRQcuO6AptuxA8QFdOtxu3AdO0nM9Uxde/Lf+4lA26H6ka5/Oh1cyMxUYjJOQ7C+R+5n
	 uprellnj8Xh/sx49okzPuo0ot2zXId5WwnzzEJaOOrWGktdEJMdNCK/pizdnfA80Qzz76
	 AQ/FKshMb2EWyaF2wHKwjPJfp5OZ1TYw1ZXntTkwd+4ORXWmRkbn4XW9agkGY+lHA2Odh
	 DdrD3mXeSmJ1KD5wi6rkT2p5Dz8pTixTd1BvgEcT+G8nRD264orNN5sy8C1Q+fTSncA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797981614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sNM17e/n5ko2QXQIamesgVaOvL0RxQsGv3yi1Nr5YuY=;
	b=UPxTRKST+2L+iSvpyJ3b2LRaAURjjVS3aXRTfDyUeLAy7rN6SeDxtT0W4+7LSsyzoI7A
	 3ZuoAc5orYZXj5ck4qrHgyRjg2iHzXLu0uRNyzHl7ilOkb3uPlaRIZeLnGK+fXPzH1hFQ
	 Qt2zAzdlCGUP8JVO7YqVMQL7nn8ooKllm9E34cDTE0PmQKWVmdyYCc/ZxoHdEYpg64Bxf
	 MVxRII2cTZMLhN6ORk6xdyAQO3lUZKVG/SxxFygBwQhkraCQx3gH3NrFqmogC1TFQGnmY
	 SKRzPuBmNCySSh2U3CUGTjuyRM2ozT0t6Qf9qQZLsCuuuwqDfUl5gEQUi0QoA8Wywow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797981614;
	bh=sNM17e/n5ko2QXQIamesgVaOvL0RxQsGv3yi1Nr5YuY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mpG8hypDtc6VZqzhPqxTQbuhm5aAY3uzh59rZNlMm1hgEarzTLqUkBsUeMbPR1+cf
	 yVA0XyZPn9MU62a/EcTwPWstGCPPwKBNNj/ptp0T7JWjdoEAkPgmgQrEC5cT5FKaMj
	 h2EpfeJu4xRT5duofuLTFBsNu60xGrF25l21jb7p67P0/peJcBNRtRxKecbXJH5JJa
	 zMsSXE/JD0k3hFXJwrQEiGhjv+a+3MrgWJXH3TZ12dzZ+CA7m+F9QkiXga1TmK+IFc
	 mjtYbvzaNrU3AKPKuPA7EALJzrXSlR77e5+lzEeRfFqreLJtvTTznNLIDvNyc+0RhM
	 izTrVYlUc9n4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C364B80DE7;
	Tue, 22 Dec 2026 23:20:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C4F86C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:20:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79F16407C2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FI3TqqGQ_HeG for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 23:20:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C4D940742
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bpkFolWP
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9C4D940742
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:20:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4ECF461135;
 Tue, 22 Dec 2026 23:20:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E0F1F000D9;
 Tue, 22 Dec 2026 23:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797981610;
 bh=sNM17e/n5ko2QXQIamesgVaOvL0RxQsGv3yi1Nr5YuY=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=bpkFolWP27AQ3nURh14RxocxpLkwP7dntGsNPDIqi829sQwGjvHbgcEwdV9o7ocv7
 PXbtRwNHnAoDSQgI9KObivzWGB2cO1dNkpJ7dosMGDIXaQdHHJJxXMAtcj5kNs/3S/
 k1j824vuFMzs+nq1ydZMR7AZeN13VR+Ejc1tO9b1P8rz0YBRmzWuWL3hjEjf8ckjYb
 xGZjFh87gDCEhVJMQysycx0ff22DpcWVa7JmRqCFv1L6iRL5S/wHb5IrG/nX+npa+r
 0naatU2uWiTM5WzG321ChEsNhgK8OWuiIlb7o8N92PeuT9VDmTiCtQTe72O9nku5gA
 MOU/UcXwTYU4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 E9EC93808236; Tue, 22 Dec 2026 23:20:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179798160849.1339459.16840066650268908776.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:08 +0000
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, michal.kubiak@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:29:16 +0100 you wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().
> 
> Add the ICE_TX_BUF_FRAG case when unmapping.
> 
> [...]

Here is the summary with links:
  - [net] ice: unmap the fragments of redirected XDP frames
    https://git.kernel.org/netdev/net/c/a74eeabc42ca

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


