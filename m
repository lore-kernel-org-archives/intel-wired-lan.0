Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E797606A339
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 05:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=l+IqFYVf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te+Ps5R9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 196554054D;
	Wed,  9 Dec 2026 05:20:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4yDKLmAO8caJ; Wed,  9 Dec 2026 05:20:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D6AD405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796793617;
	b=l6143WjIGWuwxrJy6YaRXM8QxyxcsSEQy0j2JjBikZcmWz19KfTjnvsyHqfgro0h89cX
	 8juPtEOck4gBjjxMOH3OEcP9umCuig3jpIP5xK6I359406EG2iQnBSui8R0q6DKz995iV
	 io11q2yDEjBwOjVgIAE6w8HLUaj9h8HIwF9SP75elAodQMkeJuFcOreSNL2xywUtsMwwK
	 SZcnC6wRFtK23fEOoqd4nNUyorq6TPxocz1+MDqjHF0/Pr5w/VRS2o6LqBDfT1SFplxdn
	 +C6cNCDUdnihapFY+CzYnaoEEmqlBcrfcO6E2LPeevONt979CT2qIg60zWl+b62poEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NLIGIsutVrcAZ3V8+GgIZVpdMna/4ExTjI6ZPpFoGYo=;
	b=pIi2Q1jeTdJ6A6/CMFO7j+osli9P4iBl/s6JGOtpGlF97pLjTt3TS2nNGjKsc5et8xGS
	 iOxskjgxohG2vGp+YTusHnE7YrooIe1misZrCwVky4ALYqybhM7N3WraLCwPZjCtDXzJ4
	 BE6PIPnDx7o8qRXfsZO8lIYZvtZkktbAHK3L9BJV54DtlpkNUrHgGNZ/i7RsxnzwsqcMj
	 R6fOpfkOoD2yRVaB6B/a1nDfq63tcwnRveBco/epzUjONujL2h5LpoeuMgLHn29YEh4wS
	 PWVoKV398E6GYgrn8ZHlFjrfp+po3s7Eat0/CWkF9Vt+FqVRWPpbsnlkOxdLNn8mNag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796793617;
	bh=NLIGIsutVrcAZ3V8+GgIZVpdMna/4ExTjI6ZPpFoGYo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l+IqFYVfj58xr9EVLSgyh0NUFTnNCJLG01xs/SFztzjJJbhJ5XEcZnqJk5c4gQx9u
	 H49RzUmFvhtFwf4/K+Q33sk/qajkWCxOwfUDNlulTjuxU8pZmsj6j+CD6DovqikX82
	 56LfTsFf132NkjyFtH8m7yL3/0fUVaFQHz0WuM9DZLSMJvzQa38QAvTF3dkRJZUodn
	 qdqBxO/xU6SOOfFS516ogxFLTG13e33eGzFWyKJSe4sfc641nmQ/8R4GV5p4fuSued
	 R6qm/01Lc2VxAK2rvXRHNMEUPTwqYhDZLuo3F2QqrRGa4xIayeT6k/f6HRu87+qb7Q
	 Foq6yn5BEScPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D6AD405A4;
	Wed,  9 Dec 2026 05:20:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BE85536A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 05:20:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A4B57400E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 05:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gT9q3tcP7GyI for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 05:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D4C8240076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Te+Ps5R9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D4C8240076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 05:20:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8251343596;
 Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C181F0092B;
 Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796793613;
 bh=NLIGIsutVrcAZ3V8+GgIZVpdMna/4ExTjI6ZPpFoGYo=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Te+Ps5R9pnKBVmmKzqXbOxoipXsNeX/szMnUDaPooS0DuqDUXx2Qu1ciG9zoKZs32
 rWzmscu8LONLVF1xxnsXq+G0+Q94Svz3rIhfCZlTW/04L1BTfB8Tm/Uf5VvV2Oq3Fn
 nLDQgI16J7wtG26bQpQUx2kxMiPBsDHuwQvxkFCOUksgh9cMKz6Tevyu2O7ZYDSX6n
 gvUOYWTsQtS2VEuIqkANxiJN0iQU/ZdsGZsK5QMoIM5LZZS95nUsZXDqdiVbUFaXzc
 uVjzelbbwMR7u9ZLKk1+06r6klORts3KJU48XQeOEua8n/2+kzpF+/hPl21lDCyQDC
 gqyQGy0PGN9gA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59BFD3808236; Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH, net,
 v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179679361189.1636849.12569201351520792103.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:11 +0000
References: <20261203081338.2175-1-lirongqing@baidu.com>
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>
To: lirongqing <lirongqing@baidu.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, david.m.ertman@intel.com,
 daniel.machon@microchip.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 3 Dec 2026 16:13:38 +0800 you wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
    https://git.kernel.org/netdev/net/c/4cb319e4c63c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


