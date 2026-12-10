Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54248606A336
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 02:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MDNOHrOg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGff4NDg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CAD083D15;
	Thu, 10 Dec 2026 02:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7obN8fGqxDuq; Thu, 10 Dec 2026 02:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69EEF83D4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868021;
	b=N5JGlSieGmaTZwcv9DeiyeisSjOFOYX3wxqRNzF69K+igMUpbHnQ9XCel7WyrIaMwP1E
	 eZInWBkvM/07XyGn7GEVP/e0TLKlu/rlpMA92x+6oB4KoKPKSOJiLeGNwZpNK9EBZqINT
	 bmMDQIHNG1/US2UB00OZowzxK1qTmTd06EzMSukupKQ3Xm8vJyR3CyMl+JiK6Lb/s3NYy
	 dOWIWNh67GLAmUqHrH4M6pA3VB1X24PpXx/X20Hi++AR1Mb0bL1qfnygoQbU8jDTOIZXG
	 PA3+FXDo1FQKLSwr81l9ge0y3KL/hSZtR7jpm18Q0hLjCiB6MOUX7lBqlXmDzE9tLaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Pu2evsOf9uyS6qE3z3js9xIPlPMFSOLeNbqrWLIQI0s=;
	b=CkeA39daAd4p9dqcq1piUH/rCrOOgPbSXH/rO5xoKTZK+X5/EDSX1IofYd5iKhwj+aEr
	 +4aufB85s+vTJ2qaj20bmmDYy5vrMm+Qq07/pLTfA8x3re9zSZA3ipww/O5amx07HF0Yu
	 3VM+x1RpVCDB8u/Z5xzQv95jMd/GaPFPqWMOEsVlQx0iU2oDzlJ8rHoJCoyFvYN4qTJhP
	 fFWTyJVQlVYbUxzdC2S+RJxoQyYxh1/At+oxp4p/81WigXYvMvojDdQHiSvVexaLp0JBz
	 lekK5q7xUMAE454GE1bWNEo2XSMrws/yfQ0lEYu0Cw0RtgzPLbGMmXsZZl4+l06bWUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796868021;
	bh=Pu2evsOf9uyS6qE3z3js9xIPlPMFSOLeNbqrWLIQI0s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MDNOHrOgs1NassgunGbeDJxiHZEUbMXOYL/ddaE/fGZs5m/EuGXrHg+PNqqLs58eL
	 vuBV6/Nl2faoN1Bd5eGHR2wEx9qNGinTkBU48WObz4o3z5Nbap6pruodSNDvy3Z2D/
	 +omLuFAYxEzCT0uU7jYIExgUzkJLarmm73NvZUJ4mJR34D15AZy5UgGmv517blnVYT
	 guTijeJCDqrXw0qDAokb509Jc4W38CiUv5Mdu/1Jq51d90qgPhU4nsivv7n9yFSmfu
	 Ulc/eZE/haaoBMt4gMPJXXWaBlwgialzByy2GZGDiqBcVPGwhFwwFQVN3M5VVvphdL
	 gs/yokpV1Pz7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69EEF83D4A;
	Thu, 10 Dec 2026 02:00:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EC17B2FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 02:00:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D0D0F40A80
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 02:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ht3ARX7PiMhZ for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 02:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CA51A40B36
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZGff4NDg
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CA51A40B36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 02:00:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B587D613AD;
 Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669061F0092B;
 Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796868015;
 bh=Pu2evsOf9uyS6qE3z3js9xIPlPMFSOLeNbqrWLIQI0s=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=ZGff4NDgG+7sASpWedu5p19tuIeTEdQRvsglGMeFNMwWQie+iHnJw1UdUvElO71oG
 KphASNztkBMzwbjzeCr51j1hiiZ1JrDoELzflYr5uxjI4vucJTDIqiSAVaVJT2qfjK
 zYzbJKPtwOyjmrS5DR1uGGzHCOYtV0hxT9NXPyTVd8N72LFXcdujG4VQpZqzWYGbCX
 CkascFMOfXyKO+zJivpKJiAAsD/NXP6Wc0bWDPMYK4e6CgISpB49k7a+oEMVfSJ46I
 GPJhc68uN92F6a5C8IwRV632OulsnTe1JIfmVnQn7JsEqTD47D3VR1mb66lZTh7K6u
 PQF+JjKWdKNOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 59BC9380AA52; Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179686801389.2759726.8445099299365615030.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:13 +0000
References: <20261202211046.3007751-1-poros@redhat.com>
In-Reply-To: <20261202211046.3007751-1-poros@redhat.com>
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 arkadiusz.kubalewski@intel.com, alexander.nowlin@intel.com,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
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

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 22:10:43 +0100 you wrote:
> Two fixes for E810-C timing boards the driver's static pin tables were
> not written for, seen on a board whose netlist has no PCA9575 clock mux
> and whose CGU reports more pins than the tables describe. The first
> layout is a reference design of its own, Intel ships it as the
> E810_C827_SyncE_SFP_SEC NVM configuration.
> 
> Patch 1 keeps the DPLL registration alive when the PCA9575 clock mux is
> missing. Today the lookup fails and the driver gives up on the whole
> DPLL, so userspace loses both devices and every pin.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ice: fix DPLL registration on boards without the SMA clock mux
    https://git.kernel.org/netdev/net/c/dae571a943d6
  - [net,v2,2/2] ice: skip the SW pin description on boards with generic DPLL pins
    https://git.kernel.org/netdev/net/c/5173a63cb747

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


