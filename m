Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF45606A689
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I9pKB2DG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIywL3YW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B58080848;
	Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ryr-kUkdZDMA; Wed, 30 Dec 2026 02:41:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 54A5580859
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798598478;
	b=i+IsedJ2GwD3Qo425Aok236Fy2qb49HmoldN8ObjfHpYCBjL6FWyJZS4vTRnSCWnipcl
	 Ilb5m3CLgkRjZ4Tij4+ju1NS5iQZLHpERZ7mThv0Ns1VlbkLdEmOJkKzEFZCXYtlG/QAU
	 Hd9gmKh0L8dYww9E9e5eqFptV8JhrAXWWkx+YnNPj6QkIDugDntGJt072gztKqd+qPVnb
	 +oZ4fzyRAWKzUUlkbklj/G2mqPlVbmtNWgON4DvKB4/d/vidVma1a2i6hgScdqyRz1Wmm
	 I9AyAkBp/IV6R36QdHL8xunKU6+SOtWORmLlg+zXDX1RW7vjU9cjUGB6zhhQFejiETg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=inbJbYV+9LPGz5NX8xiBSnN5AkoB6NN0M6I3i/5hFvA=;
	b=IQyAz6Er+WOHO2cFmcWPmETE+AJI/ir6mgM55y5tj+31IchT+bMJFaSzjvTkby9vTclj
	 Au6m6u63cmqp8aDXNkDhesKUa5oKDg6YKRCuyyQbR6xti0yIP22Fp4uuZKUHzQ43o4+Ld
	 2sFvuIU0Y5M71nx7NtVTnX1bs8LJc9WUVtdrVKhjFGx8YH/oHELvHaMgmkb1lSnj7dfDn
	 b8I6JYxzB4LRM60bor/Rjxndy2gzIYFosMxMvycTc3U6gQcuLO5DOURbyeRaQB62xmpNj
	 uFP++FYdv4ibbq9xB3geWKodl4mKPdUc4vUcHwc+JHwrOqTw3BKy/5hM8B03zlc1i9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798598478;
	bh=inbJbYV+9LPGz5NX8xiBSnN5AkoB6NN0M6I3i/5hFvA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I9pKB2DGo6pu2dnWkRuwaq/E+CEJ6qsIlYKktCfOCx4cQCNkHca5+lyvVSDlixps1
	 BI7NRwDn56hTmsrMy0ureqRUC47ZldO9G3k0PI0H3D/7/8N52Mqv9gJJsQW3SihzbN
	 cYptOpG9MZgLFJm+SKNXoAr1jVRZwWE+BWAuB3Jlv5Inrc4A6B5rgOAL33SzYUEGS6
	 ET95btonUnqL6ctdXiwVxfYZm+hu+KcHdNn22osd8KM0UuY9DcZAMmGKBerK390hEu
	 LNY9mqdgCE8ph8RQBVUiSVD8bWIxBR0Qbo5/viv2bV2XeufDLYRIA0NfdiBUWTmq1v
	 dUy27qXvNsuiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54A5580859;
	Wed, 30 Dec 2026 02:41:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 94BEE760
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85DAD60629
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOZueU7Au_sn for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A8922605E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=iIywL3YW
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A8922605E4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ECA7061273;
 Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C014C1F000DD;
 Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798598473;
 bh=inbJbYV+9LPGz5NX8xiBSnN5AkoB6NN0M6I3i/5hFvA=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=iIywL3YWdO4LzXcNLOdvanst47fQHyk6jSDat3z5adlHezP5ZseQ3VRy/UbNQuV1d
 D4/JydR3RJuG2RFR2Eq/FsqmLZFNQ7CsgnsnSt5Lsb3D/4OoGnMdb7/PlG8P2SiqzJ
 crgbNxHsWeeF0514vdmTnjgs0bkfd8KWslXOPSKd84plmp6blpPlz0Xx/uDCxCaAXt
 0mLX8INWy6BrPofbdU1sE4mpKKcaH61PdbFtSTA28D/AR6CjHSR7gzip571npRr650
 C2C0Ueso30RdqugqFsPyLAU6RKR5bPK47Zh7uLcba9rRdBJms+DHREhMVNPKlOjZIu
 ATzrfKn1xX4AQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 B6D5F380820F; Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed
 mapping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179859847229.3146947.9747849495052486216.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:12 +0000
References: <179800900787.3076131.17741693885420815262@gmail.com>
In-Reply-To: <179800900787.3076131.17741693885420815262@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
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

On Wed, 23 Dec 2026 06:56:47 +0000 you wrote:
> ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
> which contains a 200000 entry since 200G support was added, and
> translates each advertised speed with ice_speed_to_aq_link(). That
> function has no case for SPEED_200000, so 200G is translated to
> ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.
> 
> When a user advertises a 200000base* link mode with "ethtool -s",
> ice_set_link_ksettings() then finds no matching 200G PHY type and
> fails with "The selected speed is not supported by the current media",
> and the bogus UNKNOWN bit is stored in req_speeds.
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: fix 200G ethtool speed to AQ link speed mapping
    https://git.kernel.org/netdev/net/c/ad9622ecbfbc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


