Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76202606A683
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 02:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FkSAQGOj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF9e8iae
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A1EA605E4;
	Wed, 30 Dec 2026 02:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r6r8Nzj7igNG; Wed, 30 Dec 2026 02:41:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 928A460629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798598487;
	b=kpB8wYi/gFjvfwHhon5fg/4twBy2sg5NG3O1wyV3qtN+O2goZ6W6CgYh3YIP6CXdQ1QY
	 HGaomsJz0t+F/selGa5YYOa8SyemsyytJ2PCkJIGEJQ88rGfg7BbAeUPE1ovIJnZWohC1
	 keS8HFcbCB4Hau9g6OMW577lYq2DIwDEcrHoh2Vow1p4vRetSuIgWDXWUHZT04ABFgeHw
	 awdcRJuggPaWNgKrxsKQZBfLCnq5P97WrrLPdb7THRbOS1Zvi7lcNqLglQEYnSt+9jqZ+
	 wIt8yby/0oCL6DRxJcUmTKVpR8D+XmUbT1968NreFhuVCmRtuTDc9fc6XHv2a2JPS3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BoP1Hx82mdH3QhPOCYGMG8LecdLiS8M5T5glKEyNwME=;
	b=cEwk29eBKHKhVxjLLeqfTFZqDvdpySYIdppNOPEdpLb8DSqhjnRGxQdX4MQSAte1cxLc
	 S+k/YcFyiyTSWwRwiE/Y+OlUDV0PsrP9CA9SbzDrUWzEgPjwsDeLXchaRnFqWtY0PutVa
	 9tCJp87kOgCVh+i3M2TYj+0O/2Ex3I9aBRUksjhspHQFsalG7t2jk5fD2gM0RYq7Vk4cq
	 244KWA3bp/WqXi0C41gSuGbUKoAoSIiVsSN3nzMh46ooiFZzMYjWFGYMdmWj0g04dZUcW
	 Qr27naGCdXeXiVhqozNJJy5hlJRa7/hzxTMDV4sIz+Liorws99cLLXqVwl5f+SskEfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798598487;
	bh=BoP1Hx82mdH3QhPOCYGMG8LecdLiS8M5T5glKEyNwME=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FkSAQGOj8Z4vwP9yT4SmBsV9DG9nDfPow3YQJDLaBkBuRyLUvbjUlUdcPIAmklUoM
	 7eqaF9RrnPgHf4UkPOrrvh+FyKg3jqdCE/yL8XtHFRLfnR+jOCQjXPWwaPYCD0B18A
	 sVO0BmYM+2XJKxM6+GICQyhipEGiHaL6Y6hKu0iwSgd4pULgMXRSY6k0Id5Cq/NWWM
	 13ei4e3nYZpZXBYdZSYFnQcb+0buK2TcP98MvZiTkaibPyl28tkl1e1YkrAPENh8Jo
	 eFOnQUzrYhDTLIKSQmeBuaZzaxckwLPTPt5Mv4/4uXgECalbPg6BQONWtu8RSQA+Ls
	 M0O/mpCjpuirA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 928A460629;
	Wed, 30 Dec 2026 02:41:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C9E1760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F170401D4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7m1eaEvmPELZ for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 02:41:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 553FD401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IF9e8iae
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 553FD401A1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64011406A5;
 Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C2B1F000DB;
 Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798598484;
 bh=BoP1Hx82mdH3QhPOCYGMG8LecdLiS8M5T5glKEyNwME=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=IF9e8iaeEAWwXNXnaAJbbjDzqWA2Ig+k1sApQNHzUfr3hNanRUonRONz1hPscrQhK
 I3rN/PE22utwn9o+vg69zmqlqOfuzDDkV2NwpmqibV8ELh/hheOeX+ERuwJCfrwpOc
 hrTBXtESXPPug1lVx9OiTQZZCOC7stz9vqhgwTRLpYqNcBoQFEUodpIVRbK0o80Gy6
 aM8BYIRxKgob8QOpyyFLmTNYpK7cjjKk8owFOSJXA4EQJ9icD1FMASwQq9YZLXwAec
 ax38VB6bRgSXsl/dinai1AdN5Fo4tQHn1f8fV4eEt9qe/q6xKF8K9p2InhKqrxZbLJ
 OqE+HEbjTiUcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 3CD6B380820F; Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179859848279.3146947.13617102338373522189.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:22 +0000
References: <179800897210.3075337.13439309658448023989@gmail.com>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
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

On Wed, 23 Dec 2026 06:56:12 +0000 you wrote:
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
> 
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
> 
> [...]

Here is the summary with links:
  - [net,v3] ice: handle 200G PHY types in media type and PHY type dump
    https://git.kernel.org/netdev/net/c/212a89a9c88a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


