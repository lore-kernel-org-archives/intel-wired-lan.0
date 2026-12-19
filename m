Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9407606A333
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 08:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4snDl8e1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTfEsZR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B318A40D3B;
	Sat, 19 Dec 2026 08:50:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b1ip8TUqAhEy; Sat, 19 Dec 2026 08:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB96741081
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797670210;
	b=e+X1Km0/NWGgnfomsu0BbMkShd+RChXToc3Nd7HJPgvV0z5oqdz03c5PXSAbCfTE1Ars
	 M5EFecQr8YCPEuG7hg0FWuY1rDY0pSaYPR+1wnXfb5YDQFBlck29lnoIkmuaSx84wepux
	 UCcCVTJ8L0/8TnwbpiZ31AeVexq5HU29qYz3/t4AkAZbzliCw8XQdHkcGpw4+8urtUuZF
	 YiM32Meqtl8kkYWnnaeFUBzgg1peL7HWA2DArkoXxk8BVGEUVogPvXwWzw9w2CkNc967f
	 VorSDSNscZ1SOL5n1dHjb4UFQw8NyRz9eW7wA8YY+u/HSB6QKxbtZEHkcsrplVqiHYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IoCOs0doDTwLQy9jNU5GZ1lNPaRbFsQd61xJ1oP27X4=;
	b=k/wr7eksGokaUI57xEeyrhhv87fHAd2Cf+YjKDArb44qeKcQBIiMtOPlme2dad9W0ess
	 i8SYosvqy9pdwcw6c1p4FRzIBVy6Uy+w3qCW3uMgDQDL83UDZrlGA9V9aoBh1pI3dCVp5
	 og1tjRyK7DXzgyTnsv3eCFGVOikF1u16SiUQPBHC5D2hZnKy5Pp9OwCxOBebonno3iegZ
	 jn6xcp/FN9CREg0mRLF9bWtGBqw9yHC5q/Pg40AUqWlOWFLO1uApBR755rnnTrW8Kh1RU
	 EGKk3DCLxvyMKhJ5sMmh5/yoMTng3INP6OoqzcqKD3On+mXKYgGv+pBRtxE0Ba/Bmtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTfEsZR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797670210;
	bh=IoCOs0doDTwLQy9jNU5GZ1lNPaRbFsQd61xJ1oP27X4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4snDl8e1r5GwKlmSBDlmyX+s2S0CKMVk+sFFFZJYncpmrdZq50GAtyut9ceXJPauU
	 zYYiyHZ/iECYruuui8iZnIHM+8tBHtFOKbXKzPD3tjb+G3I1IQbawwFrb48WU5vGEy
	 VxuaehjO9tv65HtAnH8Vj2g9DPrbyE0PY5/OSrPbtlP3ISyUva2dM3bbTzcEtS3p98
	 /MtG1eMpsCZBy0L8tGhwh9Kht8p/ro2jSTTqdmBvxGi48nvDz98ug7t9+DTeYWHRPn
	 wo1uLANrC9yPEqKscRR2R/B/Dd4bnRhe/Pzt0/8AY+GBu+XGI7wvIK877zvHkNX0Gm
	 wpFjJQfrbwdGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB96741081;
	Sat, 19 Dec 2026 08:50:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9859F364
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:50:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7DFF641081
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:50:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYaVDKCU3cTR for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 08:50:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7FD340D3B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=IdTfEsZR
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A7FD340D3B
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 08:50:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4AADF60CD5;
 Sat, 19 Dec 2026 08:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EFD1F000D9;
 Sat, 19 Dec 2026 08:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797670207;
 bh=IoCOs0doDTwLQy9jNU5GZ1lNPaRbFsQd61xJ1oP27X4=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=IdTfEsZRxtu4uYgdUqZmQkBms2hjgJUjvF44bgBv13fmq0YM7yoLQBFmUk+qjqoDm
 Zcatfzn34fX1ZR+uimzUnP1ucCoXgxWa69KZbt1TnQMQvUJAjkLRMJk8tTcfQAoRJC
 r12bQKzo0m6KNDT2NFmW+qBwP6WnndXUWXBxwwwvRsxuIvN6s7ZgnYeHzpvCH2cR36
 tdchaGojxOVSX6NDYONRhe5uwZOe1/IM8dBJByYMj3/Mk3CmQ9ORFVBx99QEEdXJZj
 Gl+oI3JwnN6kJFsWG+/+bLSd/479ddwrhOZr/5uKVQBvpUGKKhd1d64+vHBEMUZvBu
 7tC+Kx8jcU8/A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 E9CDE3930220; Sat, 19 Dec 2026 08:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] e100: create the command block pool before
 register_netdev()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179767020575.2221538.15260692337526037063.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 08:50:05 +0000
References: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 17:34:30 +0800 you wrote:
> e100_probe() registers the net device and creates nic->cbs_pool with
> dma_pool_create() afterwards.  register_netdev() publishes the device in
> sysfs and releases RTNL before it returns, so the interface can be brought
> up while probe() is still between those two calls.
> 
> e100_open() then runs e100_up() -> e100_alloc_cbs(), which passes the
> still-NULL nic->cbs_pool to dma_pool_zalloc().  dma_pool_alloc() takes
> pool->lock without checking the pointer, so enabling the interface in that
> window dereferences a NULL pointer.
> 
> [...]

Here is the summary with links:
  - [net] e100: create the command block pool before register_netdev()
    https://git.kernel.org/netdev/net/c/e8397a060bf2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


