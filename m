Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641D8606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 00:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aPlmdxip;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2Y97SKO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C4C780CBD;
	Wed, 23 Dec 2026 00:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HdZaZ1_b0xJw; Wed, 23 Dec 2026 00:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89AFD80BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797984014;
	b=E6llogG0LT6gS5YnSt1Gx94XtxqvcQ4eI0d7Cjy6g7FCdsnzm+tSikuNmhwm2fjCiFws
	 52INAXODm+kAeaqQmXDf3aBYkbQgv77XV3IdEY0jZtVzprafsNIGUPa7yUzZ7GDqZHRDd
	 3hLmCJO+2cIiUL7VAvolXDUQRkT4td0KK+Sh5iwSamCci7eh2aYO5aAoY/JtmrJ5iQBwH
	 Nn15Ln6rTmJ784Snp3kES9oh0RBTBsgAWrYIGMc0Gz69pwal6ah9GEoU1Q2luD8afVFxz
	 9dwehTGO54IxvkCHrjll5KdmBZdW6o4w7+3hJ1DNv5diGXZ8P4MUVXigPbAfD3gkG6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797984014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uv1XZ+MBv6JRvNS9N4lYdfIOXbsVJLKKfj+l3pOneBk=;
	b=TW5H/DJIdrEA4OWpT64QsAgkiPOBlVHu5p8DtipPO+ub2kz3V4AJTyKBauFG2PCWrEXB
	 l9EUrPZsLqdMcJ4kpxszWhceoLK60xL5OGnQnm/6fIF9IEHNFMv1yZT4Hfd4Qonkgv0Lu
	 Bh1BXAbIDffNFs5xEj7TdINFW579j/NK+EOce4qGpT9XSkR+AVJ0dvhiNxeMIug1gzNov
	 XGFqhTsxNKh1/RRumA48EitV+cXW1xCnJk+ccZQhiRM/T+r5czObsGvhFA1WNTD9j3osY
	 aJnYPPRNnk1eGkhKUlEJXqX5dV+F1LaJE5w7oQv+53SVHT/YyDvzmZIVqCgaaQ6MNWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797984014;
	bh=uv1XZ+MBv6JRvNS9N4lYdfIOXbsVJLKKfj+l3pOneBk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aPlmdxipvjjvuZm6AdCO8wCwPTrk4t3kS0esiFpkETj0rkkMdufjI7u48wwKeeU3U
	 dcw23hQuHF3o6KtkvLz8nMdxkZ8QnSlmZPPaRf1qT/L+MVHTB0VUBSTA8RxuOcXcOb
	 Wt8ETDGUWUuTnEyEwHdTyGD9AmDJQPhzRpAk+c3XEWDjU6KXgGm/+QcbRjIrYYFB/A
	 4PEHVjOn2jKGiuC9Fs+GJUdtF/fisuudq2X7B3LNU8DpzZ3gXEif9O+5DD0Q2y4A1u
	 plMKUqEpqu61k0fkb7YvdQCVfQNt0QCx+bHoyy4E0G6TMb7ZFU2uuHWW/KiVriI7HM
	 lFFH07ScZMvuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89AFD80BE5;
	Wed, 23 Dec 2026 00:00:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5873775
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:00:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4232E40980
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2b7CC_gOxYR for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 00:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5901D407C2
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=g2Y97SKO
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5901D407C2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5F40B4517D;
 Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCAA1F000DA;
 Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797984010;
 bh=uv1XZ+MBv6JRvNS9N4lYdfIOXbsVJLKKfj+l3pOneBk=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=g2Y97SKOq9j1Wp4KJIijj4Q1oo9t3j4ZOL/9sZhhhUUy8vFEULYcxJWZ2Ti3Qdhal
 sHPYJdIFBSkncLolb7oCsbIQ8Dy6Wt2ohYG2p9BHXXDz+jYXFUalUg57Oz8APWYKii
 Rj+F93AibTZCa0MCidWqE+rqIsqaAcixc0bN2uoA3T/EqkJTzJL/usapPiOfm86CeV
 x6FNsd2bIjWS2Uxt0hbC2nseoMk0ZiZKH0iEzJVS/UtH2gUI5daGy4koH7VabtiuMB
 DefEnLs2B/B9WmHfRtZfzGRviTePJtXzNBJ3731BLdY5dCAxyQLhlJ5xyhwZV+ZyeY
 LxlUgMzpqvvuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 32D983808236; Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] i40e: free the armed xdp_buff when cleaning the Rx
 ring
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179798400874.1355307.16271719463890118226.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:00:08 +0000
References: <20261219172829.153772-1-mschmidt@redhat.com>
In-Reply-To: <20261219172829.153772-1-mschmidt@redhat.com>
To: Michal Schmidt <mschmidt@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tirthendu.sarkar@intel.com, aleksandr.loktionov@intel.com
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 18:28:29 +0100 you wrote:
> i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
> xdp_buff armed ("if (!size) break"): the remaining descriptors of a
> chained frame are processed in the next poll, so an armed
> rx_ring->xdp_ctx.xdp across polls is by design.
> 
> If the ring is torn down while a packet is pending (ifdown/ifup,
> ethtool -G, MTU change, PF reset), the drain in i40e_clean_rx_ring()
> drops the pagecnt_bias references of every Rx buffer slot, but the
> reference that i40e_get_rx_buffer() lent to the pending packet's
> head (and to each registered frag) is not accounted for by the
> drain: the head page is left with one leaked reference. Nothing
> clears the armed xdp_buff's data pointers either:
> xdp_init_buff() at reconfiguration only resets frame_sz/rxq/flags.
> The first frame received after the rebuild is therefore misprocessed
> as a continuation of the phantom packet: i40e_add_xdp_frag() writes
> skb_shared_info state into the stale page and i40e_build_skb()
> constructs an skb over it.
> 
> [...]

Here is the summary with links:
  - [net,v2] i40e: free the armed xdp_buff when cleaning the Rx ring
    https://git.kernel.org/netdev/net/c/1f1e9f64baa9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


