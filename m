Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316A4606A33B
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 00:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IbW6808A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5Da9971
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05E6540563;
	Sun, 27 Dec 2026 00:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jlxFINiEbReN; Sun, 27 Dec 2026 00:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 36ED2405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330212;
	b=qwIqo4NjWU3UVW025J0uTin3PMxNpCn0ZpZXlPlCopOMM+WXvTY94b524vTh0UtjuXzd
	 YNan8xaOVAmPpcoZj6HJs8y569P5U9/JZ67j/640/uXJT/kPd/mWvv8RYuebm9L6CY6z0
	 hdAOk4Xhu6IsCUTXvS46gscwNubUEMBmDWMGVNixxbYvOlrn22MzjC/xmglH1m3agHJkx
	 yciJPHjcSzPZqikJ9caMK35BXzfhRN5N3hzGFMpEeUPcNKrKTMokXREXApjG9Ph2HHs36
	 XSSn+oSXOxIyKI7JjQvwZWwieg6Nce5FvOPeCgWIBHR2nikUetwN7JKQ9d91VBMB4rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=frck+maGFXnMsE0tMS7vL56xWpFhBEHDDmPDkMQXsvc=;
	b=SEafQfd9rkYfiXI17m3B0ShFsoVXD02JoPVuS9ETik8GbH3RwxapiZTAuHAurfILdEfQ
	 rE3OSHQW+UaEqx6oD7jybbG53EAHj7URmIfmqTe4jHT1QCQ0NqIv4OsZyktlETF01Ndge
	 1kxwrZu7Vx8+9577FdZyYftJxR2HEa7+CXGwVWsM1l64+0SNJWhd1CzVdrX4D6ne3L8vy
	 nCGftlV2PDCATFRMUZFT58bKHmjPDy7AV5aMBjCTzlp7ddrCRL8opUr/kXubvRj/KmOal
	 lOc51Jfl2Zl4Uxed61eLTpd3XL0ZJrP12RLCaQAuEVHVH/Z70xlk4vzJ0NF54vZQDJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5Da9971;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798330212;
	bh=frck+maGFXnMsE0tMS7vL56xWpFhBEHDDmPDkMQXsvc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IbW6808A3BuYhaLAgw6uhH2JToz1VmyJeeq6uAwj5FDU6jUHKX6FPxuGMqYRO1LGl
	 XKjlRCDWsomtXhaMTWhMsDYWL+Inxs6t8jXQMctlqHoTnzz16YQmcRnYvZOIknH8JM
	 2sTh5FT1ppyc7b96RiiHYs83TC9l0pC7CYw25pvWLeoCmxQ2vud+GwnZhZAGNufjlm
	 I6wFI6brti4Rt+pOyKnievnlHqQeOesslZkbKy9toYF23D8tfDx6k04FXPDqnbajCj
	 3c8KYXdbixGUwouj6xnhIjYCi680kkKnUcbCoKVxpGTtdYhsO2HeKjaf5BiTpjF6OY
	 0UHaPIdmO9+6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36ED2405AB;
	Sun, 27 Dec 2026 00:10:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 647112A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56546405AB
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W5cYNwikxSLP for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 00:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5960640563
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=I5Da9971
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5960640563
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:10:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 532E760111;
 Sun, 27 Dec 2026 00:10:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CD71F000D9;
 Sun, 27 Dec 2026 00:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798330207;
 bh=frck+maGFXnMsE0tMS7vL56xWpFhBEHDDmPDkMQXsvc=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=I5Da9971xhC0vxfAk9v4NABxELq8frQAQCOHRxrhSv4w43tXyj3BjLAVQCrLwdzwh
 lIt9l6tzAM6AV6dqG4W9/91nTVUQkC7iEC9ZPnI6Vk2XZsPyPCV9LzSq0lTBNvDU35
 GuI2ttsBfTpSNu9aOfqC2SjBdWBaDcx9oeK7NRuqZZDfBcsLtvW0r3DXnuUaMD3Ni+
 VnGeh/hlEK/3brYvmdyLoGWUy+XAwvZrQ/zdiGkCZWgcmDoaQDgbs/BP6nj39u67Sk
 O7bLjzszCZKjKiSzPykg7cAL2b8kU20SfZfwcUTutfU2lVT80J3A3gzQ80Tvj42Tk/
 SpRtZh8NAbtDA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 F3DC9392653D; Sun, 27 Dec 2026 00:10:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179833020554.1086393.14484717420549928094.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:05 +0000
References: <179800904977.3077066.6525293371320369516@gmail.com>
In-Reply-To: <179800904977.3077066.6525293371320369516@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 06:57:29 +0000 you wrote:
> In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
> for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
> SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
> port that supports 5000baseT_Full but not 2500baseT_Full gets
> I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
> not supported' and returns -EOPNOTSUPP. Conversely, a port that only
> supports 2500baseT would wrongly pass the 5G check.
> 
> [...]

Here is the summary with links:
  - [net,v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
    https://git.kernel.org/netdev/net/c/38541e187605

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


