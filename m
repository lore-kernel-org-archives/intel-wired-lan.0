Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BFC606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 00:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ACPHGFng;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljOUMvDK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE30380892;
	Sun, 27 Dec 2026 00:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtSArlBtuECL; Sun, 27 Dec 2026 00:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0A7FC80BF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330215;
	b=q+YypT6IeTlvVhpcQhrTW8T3VkhGhqIRoDKZW3zjJjugdghhnYqfvUp8UsWTxqVH8mck
	 mQKBqjOtkZIcyJDZWchLgeZ3qCtcalMzR4AHp4U+1fErnA7HsV70oBl0laD8McuiM6yon
	 SsmCxn7ypUHUc+XZAEcSF5YWKMmtH8G5QGQAPHMkbaf+NejaI9YHdamsyUr2wNL632d59
	 NnXtspsDObKreJqBts5F3XtkBMBPAJA8xN9rVZ8ne2cIVtzEwQMWX5YBYz0i/lalUZuSV
	 M4n3AvRCYKRljkHXGmJHOhK5QxP0W3gdfz0rwJCCs0PX/XnxFqP5FW2rKMwNRGl9BWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KBysaRGfLnZ0MoyPGb/jpiHb9i/6QDR0q9tuQQ2SA/g=;
	b=kxUquGnZiOmHDAMef35VP71WjPKTm4XbNcMivBpcYS22Yj89caR/PSLRurh0Vg31Z46Y
	 O1xzCYUWV7CTuKgSTFgVhN3Hl88/LHAQsTuUOH4BekiDuMBg7Jr8yei7WpSwrJ6vNhe0u
	 ehKby38Tc3wWSGFAY2fOnsYUGkVigfA/wG46odi/Q/aqAn99VjmWktuoc180v+LA4h9DH
	 nBplTm3HteESQD1DQxZVy5DEG9UiXsQV8AufTDqekkLMwdrA3HVMlBFXZ5c0uK8yDiaR4
	 8/B03XDh0Ov6zr8UGWYO8ggF1SvyM9jSL1YvM4+d+D6RWrPpa+95GbvimCTmS99RxEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798330215;
	bh=KBysaRGfLnZ0MoyPGb/jpiHb9i/6QDR0q9tuQQ2SA/g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ACPHGFngCdpPfMWUXzAFKlvolqfM0x08PwAIeGWzLc3pdlRF6NOGZUbBaG5T18Kag
	 rzfo3SA1LCc73iVbjiaW50j8uqTqNiGa2NGV3hV4+nA6Fdxg9lt9/VeWgLaRnTKd0D
	 ePJ3WIUz6kDt+KXdwI32sGPR/AMiPli0vmqYzX2h+ip/ts1BZuN4kLbVa0g6iCU2fP
	 QuC6gBj2rX6bzEBkjWAIA6vBdDvHoSRfRK453OWHPK7V6Ajx0P63T+JELZzcKulgMa
	 DMTccPTBafI2PgPXwTS3DNxxDqIqsRjQqZiY7/bgv+LN6gc91umLDT2/WAP5kqWU3K
	 qHSdyoC/5FDzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A7FC80BF3;
	Sun, 27 Dec 2026 00:10:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 630072A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4901F6062D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wCL-o3GzDWYq for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 00:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6BC4C605D2
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ljOUMvDK
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6BC4C605D2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2A19433EB;
 Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D031F000DA;
 Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798330211;
 bh=KBysaRGfLnZ0MoyPGb/jpiHb9i/6QDR0q9tuQQ2SA/g=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=ljOUMvDKBUtcTMa0Je7SqJGZ0qKSgcuwV07HKFoVu53StoJ6Q5SyLVIO8WNYbnDJV
 gCDM1rVmOLkwH3B3RCr0aTlP1n3VPP8aOYNV+/ujdqkVLPJdB+r81vr8KyycX0zi/a
 u6KinO99xh9gNfR9avjTJEvX28RL1AFigBm0/kGJEcq+nKzb5xVC27MbWF7BnaA7cR
 EKNiaW78iYMjD4p7PoI/3NNI+3gsD1jmUAj+o/Vh25bfLrNUGDRSZHnTTsY4IX96/g
 Xrp/hv5QBMYLHW4l97Emklna9pUxyxCgI7BtRNFi7vNOUnUniG/KbfJWHvbDrnyFkE
 k0OJUXD6a5fkA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 79C8C392653D; Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] e1000: always cancel the reset task in
 e1000_remove()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179833021004.1086393.8600569776091402292.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:10 +0000
References: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
In-Reply-To: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
To: Joseph Telaak <joseph@telaak.dev>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, sdf@fomichev.me, joe@dama.to,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:28:01 -0500 you wrote:
> e1000_remove() skips cancel_work_sync() on the reset task while
> __E1000_RESETTING is set. The check was needed when the cancel was in
> e1000_down_and_stop(), which the reset task reaches through
> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
> cancel_work_sync to avoid deadlock") moved the cancel after
> unregister_netdev() in e1000_remove().
> 
> [...]

Here is the summary with links:
  - [net,v2] e1000: always cancel the reset task in e1000_remove()
    https://git.kernel.org/netdev/net/c/0046ebb6ff54

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


