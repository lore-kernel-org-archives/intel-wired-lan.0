Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146DA606A33A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 03:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GGZycrGb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRu2bAVQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E118680AB2;
	Mon, 30 Nov 2026 03:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6MMFK8Yua3m; Mon, 30 Nov 2026 03:50:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 406DA80AEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796010616;
	b=E+R7bK3097DuNjSSDXvUfIAF7zUZcqY1ywJRBncSQJ+R+A/mf8TNYcN1zjoi9lbzMkxv
	 BHDtDPSuFV2tniQ4l65BSRWftmUDoLSVxG+zfeB75ccFYpHUfi+0lYEdXfW2/Kan7yD9J
	 VvNsDQyYvCFO5Lza8o77Xl/+eygSCMst1SooiWGnetNV/aP0BFMzOAs4hCui3H1Ppg0HI
	 0oyLCd/V+lefJaF8eNcO8TJx37qgJfSbjeIA9LXg2K6R3xZlW8PXyToDulEgq825/Wtxm
	 OxBI0OSTxy1APQlDDqJiI0I/ilSLiAWTLJX7forB3gN+XCFKvtOeVcn7QtlmD70/Idg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796010616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=u+USCVaazTwul8D8KRkJHnqaDU8YXNI7VwQ75aHQkrM=;
	b=mjaN+H0pJTStYFg8SGQqesA6MccZFDnHoZzbktrtO6KyHvGEkhsmkIEAlRAdXmGwws/O
	 wsegd3W6W3adCeKWDJyOP6iD+szE2uJJp/m0gjuYxaSMzq/hiqLVnJ6k4yglhHKgIZVEy
	 yjGjbxgYmHmc9r1twdEO2NuYWO9xoqP1sDZE+fa+yI8TvPtMZCJvM+GbhoGek2CtOnt/T
	 PSOv0rr0vWfh+wE8vyXzUDBQSRfoIf13qfJyhIV6sxcXGPlrFDjGI7FIanqa4M3H5XsHD
	 8HhjbInbxISVZzrrz7uJZTjQNyObqbbtY59Tz1vSrt5IJx2pjI3jx1htIegk6weryQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796010616;
	bh=u+USCVaazTwul8D8KRkJHnqaDU8YXNI7VwQ75aHQkrM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GGZycrGbYRarnPYW7jbdfv4pFcRuiQbc8XRV3w7O0o4lf6bisXzv0Wx5SxUbjHTFh
	 1VoNQP2ZmDUHH52lPqy0U9GOZe1Qc7InzWhq/3iJ2rEDcYQqfxdxn8nav8eQKBbOkZ
	 dVEi9GYU3xjgJrajMPq/yRBwoudfq+ZxwlP7z3AMZJ8tFlLhj3z4IKgoxMDdfZztHz
	 i7KQ2AQrcQdRGlw2BDUWgVocLTRNukKQ8lgK5zNBrpY+4f6En1QqU3zWuDgGfWpKQ/
	 i2iLA/C+L9dcvPBbVQQ3UZYZqg6LUFFT6sgCIGA47rpMcfqhtvD1/ehgAFyhJt6aip
	 ZFecLLeYF2+dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 406DA80AEF;
	Mon, 30 Nov 2026 03:50:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E9F9373
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 03:50:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5078C404F8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 03:50:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t8yV4EDC92G9 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 03:50:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66A81404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CRu2bAVQ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66A81404F4
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 03:50:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5F19A613F8;
 Mon, 30 Nov 2026 03:50:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64B31F00897;
 Mon, 30 Nov 2026 03:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796010610;
 bh=u+USCVaazTwul8D8KRkJHnqaDU8YXNI7VwQ75aHQkrM=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=CRu2bAVQWCSuCiDz5d/t8qHkeAgRxesdP/drH9G1brDVLRQ23vyEZzr8DcecbZVx4
 xH2V0e6LAHrOiZdat0xT008AUA80I+CWXhC84/TV15Zz2qVNYjJFnD0tMMiazU3KeU
 BusLRFQ8xtK7Yd3OVpzshgfOGw5OE0/IZ2vG/zg0If3qiModYD+0kp7sKdto8TRTSF
 DTFzPBThP8OIOrb/jw8gzloa3rmALAH6fYJ924TfvqJvZ2nSsL+F5aD5ReoU50Xy8w
 O3zmia19ZxGHp7bqDB2VR4muBrF5om3tX6af8JSrM3CtWOr28CV+LMosOXREk+WQpJ
 0MlrYXu9HO7xg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 AE6ED392EA7F; Mon, 30 Nov 2026 03:50:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/2] eth: intel: fix unintentional symmetric RSS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179601060924.3033121.2185756446890771597.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:09 +0000
References: <20261123205600.1794292-1-kuba@kernel.org>
In-Reply-To: <20261123205600.1794292-1-kuba@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 ahmed.zaki@intel.com, jacob.e.keller@intel.com,
 intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 12:55:58 -0800 you wrote:
> Fix Intel drivers not handling RXH_XFRM_NO_CHANGE.
> 
> I had an urge to "fix this in the core" and hide RXH_XFRM_NO_CHANGE
> from the drivers, by fetching the current config instead.
> But "NO_CHANGE" values are already part of the driver facing API
> (hfunc has ETH_RSS_HASH_NO_CHANGE). Besides we can't _completely_
> hide RXH_XFRM_NO_CHANGE from the drivers, since we want the drivers
> to be able to populate the defaults for new RSS contexts.
> We need a "user didn't say" value there.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ice: don't unintentionally switch to symmetric RSS hash
    https://git.kernel.org/netdev/net/c/c559bc39238a
  - [net,2/2] iavf: don't unintentionally switch to symmetric RSS hash
    https://git.kernel.org/netdev/net/c/16ba42d2265d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


