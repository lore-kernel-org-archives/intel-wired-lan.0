Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC30606CCEC
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=00h3YReH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+Y5ZLhT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41F14606F2;
	Wed,  2 Dec 2026 02:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gA9ureO0ObAo; Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 81E2260740
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796179222;
	b=Th2faCifyNGa01H5OtRCwW9DJLQ22WWPAt68cWPNKZqTG5pmj+8YlUjOJ0+7iIBa+Vug
	 7MpyMSqVOzXCwDcthkLdOvjWyXJS/FXEelejP2pZqQt4xsvdGfqrD8jNNmTwbg3QOGYez
	 cPkdlGp0TAJBeiAATLSP/ZndojiH+UQ3ANQo2ByYx05zXsnkUaEYKTVvG9j3CalDpd6bs
	 N/e2JOr91sqcHHb4LK7ueiZiz4TSG0SgSz4Qy90Vum3GG55y1qT9x8rgiT/zXYf0+teCV
	 K5C4JgM0wpv0e6/q2JD5a5+T2Vf6QWuNGMqeJmMzcWcN9QfpaABjjoz1ThnS6mipUCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796179222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sW5jsextPfs6MlELDVNAHHOXP2k08L2DSmv8kxrdfNo=;
	b=Ox2/TYhEiRdIeaBWSinmbCBzOc9cbWtf0lxfTsMK/Ks7gseL73omaBz8ojtJJo0EvX3t
	 uOW5kDip4LxfzUsPJ4IutVGaxSuqiKm0v97mrkmrzzTCIH3sedgoqhdm+7SO9rq8LDlMl
	 ii6IutGgFbL6QR9PqGMsz2BLpd+sim9ozzCtL3U9O2bgly+Uy2xTHBjRtaJYaTghWWpda
	 aoHz6xy4ckv25rgQ5jGU0rPgU5rf5AjGGf8+NqKVPoUsIAOH+Hxa+9ddxZKSaU75Y/T2v
	 lSpBiJjZ639WFCtEeBFQIAk44LjJhxzb5fmmd8eTcuZacEwwTumj5c6ve5ks2Xcbxiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+Y5ZLhT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796179222;
	bh=sW5jsextPfs6MlELDVNAHHOXP2k08L2DSmv8kxrdfNo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=00h3YReHBU5SYvvSArOhIGIIGD8Rlo225SKIdXEpvoLPAyOg3ggTINYLjRdIFC2k2
	 B2Ta+Yy8h3xr9NNPcfWIGttynvSZLP2PemTHIowiFtMEqM+cRCLzG3MXxMlUqiDNen
	 ryKZd2vhYicJchYhnzIUcs7K199ppS1oaLwWd3TUdxnKDEsGQfjgqozY06vBq/4bLW
	 tVXTX5k8TMF42t7GrIcULtbFY1gp/uyI4xATmvOHF8D0mWJwZPU6ouqMUudn6aUwzt
	 0U9QMqMWVK1UIn2Say1gHRhdHWs8Ezm2S/2RrfygXNvwVGwUzyWhwjOObXH3kzGEfQ
	 TAkzC/BmBF23w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81E2260740;
	Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EB7012BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:40:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D12DE606F2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:40:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 79ZtQU5B3mO8 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 02:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D654B60740
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=b+Y5ZLhT
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D654B60740
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:40:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28AA361B4A;
 Wed,  2 Dec 2026 02:40:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81291F00893;
 Wed,  2 Dec 2026 02:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796179217;
 bh=sW5jsextPfs6MlELDVNAHHOXP2k08L2DSmv8kxrdfNo=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=b+Y5ZLhT/Ubs4Snr8H0rPmb3M65uuhPv/9KbNDgai1y2X/jpLriw2C8Ncy9UmyuJ4
 iusW6xziuxYx4s88Y35w+D0vxNyQXCXbG/2/uciwW2EOjKV8oDabcxETSM4W5BIO9/
 NU9uHbn9DIMl8ChzDW1WB7J6jVcFdwBFRj/lhSwEPfU2xpGWUWkNlLUagoWHOMTEvF
 bzY35nBpVKvTkokJHfl6Rvo/7mds1EN3qSRCFFmmBE1jB/8iOpzSLrghv9uhV8C5L8
 hLn4oYyCdVDcqeXiOuzwu2ipjizz/s2LMBVZ9Oo20OL6yIklwTfEdtD3oHbzsjqbLy
 CkykLHYZpxB6w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 AE7FF380821E; Wed,  2 Dec 2026 02:40:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] ice: do not report CHECKSUM_COMPLETE when an XDP
 program is attached
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179617921624.1132066.4375377232160932208.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:16 +0000
References: <20261125095201.98279-1-tianyi@cloudflare.com>
In-Reply-To: <20261125095201.98279-1-tianyi@cloudflare.com>
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, paul.greenwalt@intel.com, alice.michael@intel.com,
 eric.joyner@intel.com, jbrandeb@kernel.org, lorenzo@kernel.org,
 alexander.duyck@gmail.com, maciej.fijalkowski@intel.com, bpf@vger.kernel.org, 
 kernel-team@cloudflare.com, tianyi.gao@linux.dev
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 09:52:01 +0000 you wrote:
> On E830, ice reports CHECKSUM_COMPLETE with the generic checksum (GCS)
> that the hardware computes over the received frame. If an XDP program
> changes the packet and returns XDP_PASS, that checksum no longer
> matches. The stack then checks the packet again in software and calls
> netdev_rx_csum_fault().
> 
> On Cloudflare servers, an XDP load balancer removes the encapsulation
> of the packets that it accepts locally. Our production traffic hits
> netdev_rx_csum_fault() all the time.
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: do not report CHECKSUM_COMPLETE when an XDP program is attached
    https://git.kernel.org/netdev/net/c/df0b4706d77f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


