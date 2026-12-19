Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B9F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 09:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wjI7QiEE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a51cMg/g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E03A4104C;
	Sat, 19 Dec 2026 09:30:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4MtqyT2L52o; Sat, 19 Dec 2026 09:30:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C337C41048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797672648;
	b=KQPfbn1TiQ00a/2cTA+gjcRR6QIp7ghKA5bdVkYknekUTelohQNdJJJERckCfEf28GST
	 4Q5HAYKdVaWtCXpBMuLj/FXBFl8PbRXWzfTYjCbUVQXFWfssInm8qTWK4gkCbJiEwATxs
	 UHf553peIFwrkZMZzlPI6KxkCdHLtjlkQL8kHkjedU+SEOFVBIruFJjGA7u2lTHyNldAv
	 XAqFL0BKCqc57mVWeN4Yf33vnrtDJNvOtu9WdSVk0957IkXYJXw+fN/9owSRsxYquphyi
	 sLmwlKHHKikqYa+2dh4Q4tLV1X9pOY52de6Ivq63fWuEPA0CuO0b6fhS63VepU+89Ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797672648;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WAt3loisQYHxKwbze8+NtCzOPNfh3ODaCWvD7ebgaR0=;
	b=s84fKFr2vdtk10GJmeKUfJRDRr49kMIm/z/MCBWohXISK73gGnxGg41GU6Tdby3v6A+5
	 2kemU6hEKrk7W71mJkBpnLcyV5uxB0EMDm/Kp9GBXYIckQrBj/5mpnOkkJmbVEhamYRPE
	 w1qzjVeL5bywuCPtQroqrY5yICY2ISRkqamDqL+h+TLqW2opdIjuJfYLUgpLiOtL2Ta7U
	 Io7VPctzdKmIqf0b7ZM6Pe+2Op5UGMSptYWe05Hh0vzce2TglS0KnP9xVEwGMnaQqsDte
	 gK/dNBgk33FK458jyysBp7QjKgcxD5IOYLyKRqtv2KYUKtTX6QvFYZiSLbGIMOlohJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797672648;
	bh=WAt3loisQYHxKwbze8+NtCzOPNfh3ODaCWvD7ebgaR0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wjI7QiEEVCOCQRIoJpGqR+Ndps5HUe1s2x33xTsAjZFfLA0/8blAMlLxOzZ+K6W3z
	 0WhpUmvqIB6eRza3TK/Oj3MDKZmUUZPUTtF17DkZrEwtSXuj4HmYUPyVOgTM5ZAD4n
	 qF/Nl+bhKNW42hq7HitGqhl2n3QOCTV7YIiwMBwonmdIHDzkhLpQbvj/eiawpg1I+H
	 3J0cNC6D4UTPOa4dj3CA3FFXpAb9ITOj/uzGstLSUdMcOWC3xARpeZtofkVSST32ow
	 p5tjYAj0z1VTm1YkjIelhsfeOvE0c/iS6DEHSl1r3nKQk7hwz4kDA3LCSg8pTE+ia2
	 vHWeYGb2BY+yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C337C41048;
	Sat, 19 Dec 2026 09:30:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AA4A71A6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:30:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 907F8822D6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:30:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 86IKeID3-ilj for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 09:30:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A685180DCC
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=a51cMg/g
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A685180DCC
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 09:30:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C5CA609A2;
 Sat, 19 Dec 2026 09:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A041F000D9;
 Sat, 19 Dec 2026 09:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797672643;
 bh=WAt3loisQYHxKwbze8+NtCzOPNfh3ODaCWvD7ebgaR0=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=a51cMg/guPwseyB3MGC+dkK/wgh0Mqo70/MFBxjvm0QxY8tFUJCQcLwrZYofH55vk
 vp+USVr64LmiMxSJzBWh+LBpmsXz2mj8Uxq0top946oQztLT/EP8kmL68EHt8xboLa
 lFAKMjzg4eMeT6BYq9hLO8df0Uhxo0tHyj+0HqHtl1XP4wM1BCHRMDZ5k0Fn/JwsCk
 sysoHKW/u5trdENHP2b5AxyXMaaHfDp7ugHbc7GMHBJ5GKftr1rGb9wOZj2icvJ9j9
 yjRho7k2qn3DM9j5iaIABqIL4+8IlvwYlrH3z/R8GR2Hm9QoFs7CpHkJIL49nwD8F0
 GqYDiaUq7SXPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 ACBB03930220; Sat, 19 Dec 2026 09:30:43 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] ice: Reject short IEEE App TLV before the length
 subtraction
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179767264237.2234004.7797922967487465849.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 09:30:42 +0000
References: <20261212042640.1706-1-lirongqing@baidu.com>
In-Reply-To: <20261212042640.1706-1-lirongqing@baidu.com>
To: lirongqing <lirongqing@baidu.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, anirudh.venkataramanan@intel.com,
 bruce.w.allan@intel.com, intel-wired-lan@lists.osuosl.org,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 12:26:40 +0800 you wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_parse_ieee_app_tlv() subtracts the OUI subtype and reserved byte
> from the u16 TLV length without checking it first. A malformed APP TLV
> shorter than 5 bytes underflows len to almost 65535, and the parse loop
> then reads buf[offset + 2] far beyond the LLDP MIB buffer.
> 
> [...]

Here is the summary with links:
  - [net] ice: Reject short IEEE App TLV before the length subtraction
    https://git.kernel.org/netdev/net/c/babf236cec5a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


