Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1161B606A321
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 01:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A8YwnANZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVHJkN8E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E51E540621;
	Tue, 15 Dec 2026 01:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m9U52i3rPLKw; Tue, 15 Dec 2026 01:20:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 242D340623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797297613;
	b=J+K8JAbUC+jIM/AhvU81wIp80JqvZMqM6hWOcKkxYA2eXBwqqdxtQ2uk6uRmYKfWrTzF
	 t32Vgr4P1ZlShbOIvC4tmHIiWxhJ7mIB7GM80VEYVya349xrU3E0Rdc/9Kt0jnbqVHAsR
	 ViipXSpt+4CKyf2YC73CIxNhshUNvGAE9FlXeW/YuGsRocVWEI34cO3093h+IoznbnmOs
	 B46JJhsgB2yh3JpfZ834R6QKpgMr69GyYdOd0IuUfp7oYCNHhKl6QemhsszuG2JA6041x
	 BfEM2ew12CNCGGKTAcoWmVUciekj4QNyGx5ckWp7Tj6Y5616CkmfF8GL1jLjL66tjfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LqlG0vFQqvTen6gutQMVVvOnoTYlpk8wYFWpWNgohJQ=;
	b=V2MQwmcdYdwFEiTT52siObRBmlBB73zUUqq4HShcCZmFI8s9kG3X6V44CSD3KsmfUyDF
	 596wOE7/o/Yh/QHmeY2APx+ZB5hV0MnMLj/mqCKsJt+UtAHbeBXnwOdc8fuGm3DibK/9L
	 Efz9WYP8YxZeS36l+uCAdRfdKeLZAiACQlDi09v0p2PwEsEXdRM6VlFbmNRaTTNjehIke
	 PL7yaql8iM8Nd0qKVd36YzY/08SFghxriMYB0lvorZ7ZQqCAnw+71hX4/MNnzzrgIihm2
	 /hsVg74WYKuFfpaCjLtMj8aYDvybLklPWzgZGGoqJg2ZDAdoLnoI9svWocSzID3K/Ig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVHJkN8E;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797297613;
	bh=LqlG0vFQqvTen6gutQMVVvOnoTYlpk8wYFWpWNgohJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A8YwnANZl3vbSO1oxJCunFT8xJiZav6l3Htpjgc+L8SAOMHkXzjdlLI43wdh0ELQl
	 zuGxl9n5ByvE+zy2VV4yIRKWOWYH+sxS3D6HlBFC4n8MzOEbOoagtf3QJeslj5R8Gq
	 29cOvOdxlUz0Dsc57M/E6SxtKy2XIceBNW80eEw9AZZlKCxfKeCAkE7WKp1dpVRiG+
	 BMo1LElZ6Y4vu3DD5w3Z7zyrNpCVoCKeGY5R0SBIQ9nUVzz1tLC3pHG7j3hKO0k+Wy
	 2NjfJRRF6YnazyFY5ba4KAexTvnx1Iz+/va63RbSO2xHvW7R6SGZUdBMK6gSx04VsY
	 fRnw+U7wIZ6Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 242D340623;
	Tue, 15 Dec 2026 01:20:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 10DF425C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E768F40623
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YlV8k2zcbE_9 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 01:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E17B40621
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lVHJkN8E
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0E17B40621
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1BE5740B50;
 Tue, 15 Dec 2026 01:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BF91F00936;
 Tue, 15 Dec 2026 01:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797297609;
 bh=LqlG0vFQqvTen6gutQMVVvOnoTYlpk8wYFWpWNgohJQ=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=lVHJkN8E9NxAqcACOhCCF+IULm0UKnI7PNnVnYL6Sggu/Hlg4k6h+Uc8mSMtmJuRI
 tJGUVr6cVL2jk3UhmjncWNluAiNwKDIl4MAuwZwN0cNpq2D7QmRtRUUCPoPDohDD/z
 3nU2zmKfTzu1/PLbYn0tsAq1Mem4z/Eo/RNAu4r5SI0PrR6tXjleKWmWqdiMuVPn7U
 7kA+DhYR7QQ65raUBXSSgJ2GImjtfZNFJibOkn+QvPYeQ1+RrdFoTqq4xvBZ4dTza1
 mhwtQracUJGPxuaqIKKqLXfwcxVte8LMTuv3TLLQ+V+hwYNwAjRdvAA46K+t4Ck67E
 9j7CENO/BCIgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3D543805DAD; Tue, 15 Dec 2026 01:20:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179729760765.3778592.16492620200612408690.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:20:07 +0000
References: <20261210075229.2611142-1-bjorn@kernel.org>
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de, michal.kubiak@intel.com,
 dtatulea@nvidia.com, kerneljasonxing@gmail.com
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 08:52:22 +0100 you wrote:
> A packet that AF_XDP receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the UMEM,
> which userspace can write while the kernel uses it. A rewritten list
> or count makes the kernel read and write out of bounds.
> 
> Patch 4 moves the shared info into the buffer pool. Patch 1 makes
> libeth count XSk XDP_TX buffers one by one, as it read the shared info
> at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
> a tailroom that single-buffer pools do not reserve. The generic one
> sized the skb head from the frame size, and i40e, igb, igc and ixgbe
> read past the data.
> 
> [...]

Here is the summary with links:
  - [net,v7,1/4] libeth: xsk: Count each XDP_TX buffer on its own
    https://git.kernel.org/netdev/net/c/c6bbbc54589a
  - [net,v7,2/4] xdp: Size zero-copy skbs from the data, not the frame size
    https://git.kernel.org/netdev/net/c/23a1fa73d5ad
  - [net,v7,3/4] intel: Copy the exact length of XSk packets to skbs
    https://git.kernel.org/netdev/net/c/8bf94d7d3979
  - [net,v7,4/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
    https://git.kernel.org/netdev/net/c/4c75f44bd87d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


