Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EAD606A33B
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bGo/zmRb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unuka9VI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00107404EB;
	Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EixGi0DTLA3j; Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4188B40500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814609;
	b=sFgBJQ4dCjTf8rZGbU5/cqwNxxDD81Bs0rgxTZVY26o1tbXqKrZpNYB95l/r+JJ7/22c
	 yuv6SmWOoaWgFuVBpR1hiJB+zYikvnJaSAKwOVZEt0bWxQCQ/gAkS3NUjvI4MSY3s7Xzp
	 BrK8Y05kj5YJizeEWlQGGIYI7earGJAsKvjFKZLmybEjBrxmJ38/zeJ8fsby3Gbmka23l
	 Ktb2p82IFTKmHch45F9XAHER575xE+VpVZTHZH/MLbxUtT8mXZ0T7M+XcVlB3QAPDehzh
	 FOWyfr/j3bFqyH1uf+eM8Sl+9HyQXbCQ3GOF8pl151SFv32XZyuRBBbGaW/Z4fvCE3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814609;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CVHkZ5eb2gFcpRljbYFRH9ypc8bPaZ74OAiRXnMw90M=;
	b=bQUBQLiYqcDameRVOjk2MkD36GgJP2/ttOTBgxQhmuxpPc9Jf+iblpGdKPrJMFv6zZa3
	 +aYNVdJMaCXvyvMx6b/sMoB8ztuMZuiUNxw/5xoV+6Bi/0d0RhuPr6qF+irKAdUgfFSzv
	 N2PFelyc0Tg4v2tLSOScYrNpG3M3na7i4JWBr2ca8zk/aXG+LUaZBrrNIwqxAblz4t/pv
	 swqA+tyC4Wj3LpkKGmsqPdHP2xbF/s346886Vn/23WBx/G6oJ3zFmQcyOeEKbiUHGIGg8
	 xhED9l4K5Rf+soeA9lSa5Dr3GuUmQS74+B02fROmz0t8GIrv1Wr0FDuQzLr5PFsQlQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unuka9VI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814609;
	bh=CVHkZ5eb2gFcpRljbYFRH9ypc8bPaZ74OAiRXnMw90M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bGo/zmRbrZh3tzhW/D49NkAy2sVlxggYa57YSiQh+LQxgE7+uym+eVeA2qWfW1puu
	 uoTI920vWoDhdTiQhWS2kkSZP4QK177Yps1SR6fDkE2OOuprNFwMVTS/H+osHpqkX1
	 2QtBXPcXUeQYNC0cvmq6WnJyBhwMRN+O6mHneUGOMKpcZRp/8gexslQaMW/gT4fCmd
	 iKzgC+N0cuy+hzfoLMKXaDHGzgViM4KNlDz89WBIxWVpT7uhTto9k82OuLXDdJ4bWV
	 iZKzExpf9+nT4MmuailnLtYaLOhB4wzaOlfmT42QdEogTsA08NJvvG077KotrIV45Y
	 UFRy6MrFhaX4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4188B40500;
	Wed,  9 Dec 2026 11:10:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B6489E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F1F8740450
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFMJaMrz87Nh for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1035A403D6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Unuka9VI
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1035A403D6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:10:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0AFC243E97;
 Wed,  9 Dec 2026 11:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9A51F00A04;
 Wed,  9 Dec 2026 11:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814605;
 bh=CVHkZ5eb2gFcpRljbYFRH9ypc8bPaZ74OAiRXnMw90M=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Unuka9VIhSi1/WAMZWTlVd4I7sqNxKmVqvMwvZIKyMH46vlvBcnASTwFJ/Wef0VFD
 lJLJl3V8wAbWWG3OtsTT5mAVs70qxm5wNQqLDXog9oEsjjLFSCCQspBHgIT9/HrTLW
 13BYZ+LmbCCKyYp9nADUXpUbx07pfJHvT6OFgTkOt73XehjxDXcBI2B5a2xjd8moIL
 pKCd0huN5Ju/rm7vz+IY2Fyn6dPEf1XU2321egpn7HL4edQ4LcMwDU0ghbxejFwON1
 wCO8TnjoKR3mX2xq/1arijPJFKnqy436bhRzzo3AQDxbhKLq85zaYoSUMi8lkIpsJB
 LFRwHOxi5OUlg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3BEF3808236; Wed,  9 Dec 2026 11:10:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179681460467.1805531.16298995499372648117.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 11:10:04 +0000
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
To: Frederick Lawler <fred@cloudflare.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksander.lobakin@intel.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, michal.kubiak@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 stable@vger.kernel.org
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 02 Dec 2026 17:01:46 -0600 you wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> [...]

Here is the summary with links:
  - [net] ice: Fix page fault on XDP_PASS skb allocation failure
    https://git.kernel.org/netdev/net/c/8edd5216eb40

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


