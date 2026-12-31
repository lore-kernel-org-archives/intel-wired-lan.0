Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390DA606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 05:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PJHOcXan;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ikD5Hg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 178A460712;
	Thu, 31 Dec 2026 05:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ln8qoVX5tN5F; Thu, 31 Dec 2026 05:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E37F606F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798693820;
	b=Nk3acMHY8s6e0kxE3Qkexnh/wprKhKeIjge3k1Gq+T72XH8U19uMME3LF6X2qKzqwfPO
	 KHQIYVpFHTIcrxrdbSmN7s36owe8sHznbqdnh51LNSnsY2P4hR3BJ/FqVqOQw5kOUNVwq
	 OQwODEA7+X2wty17HFEihvVoo0BuxMHaz15Ul+anKf+FuwniEaW0+eMfiSyXaxkPeFgaH
	 eK/3kHj1HuJNwQjeV2CSCH0USAiZ0ZKPX67PkJFvPNV/Itt2bt3t2jhYP7Hhj3XZvtR/C
	 lABfghmbO0GZKHDI8LoHDcOhpaUY8SSnNQdzwX8ignT6BZWBpZD7yhmYWxurk37kEMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798693820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=hvtRI7zTziwPk7YiZcNuqa1fV0cVTDA7LJghSV67UMSevwuQbxpdEOhqeQ8nFxpct/NZ
	 NOD/nWdrGkoXdEC+hAWS3gFQSDiUXnkeayDm2H9aMqZKwmbvXZmjLLWqn+leTxUYcEGBf
	 rpRPIz/GWbddv3+Y2SLTAl+ELfB8WE5/I17x4Fp+4Pr2XASkonytmIxa669ua1QLQ+s9S
	 vjcsSnRo8muN6P7cCIRrSPDxmKNi6A2nEsoJYpyaxxFZ6FEaJB7faIx0qR1FmcRJhejAg
	 QmMiFSQWl3MJLTs3D3lXzulXf2+31O6HsS6hQ3U74LiJklWh3VapCBShVQXDVL/BT+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ikD5Hg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798693820;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PJHOcXanPn0TmsfHYK60mPZ3SbhlK06ylpiUtyg3ISWTb/DRqFzgLwu0wNMEZteOL
	 FVs+ZE2g6wsqvhyDYRpjJIfPBkHSzNPxsS22X9NVpGnIt+VeLKBOK4ZG1Ym+9pTpUU
	 khPcJNdRxPE9QxgoALvJZrZQgqMJxNjdp6kWq6u4KkGJpSLUcGP+HCCDnd/bsrkc3H
	 adh3C5oT0QRmGZ+P+mEae65gHzCJvozOQP53IVuMcr60dDnRp7AJuO1YRoSWbQYezB
	 kjRjj1ADIEZsSdmmeqOSZDDfoOzS7mrk7DAFHBoDQ4Dj4gfCKbMp7r820M4vlAZuT2
	 okNFowLsQx5xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E37F606F7;
	Thu, 31 Dec 2026 05:10:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DF58A448
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C542C606F7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vZGC7DozeT39 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 05:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0CBF4605A9
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=R3ikD5Hg
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CBF4605A9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 983D540237;
 Thu, 31 Dec 2026 05:10:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53AE1F000DB;
 Thu, 31 Dec 2026 05:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798693816;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=R3ikD5HgKQpxQsiJ/Mvh2ESg+l4EjWgEaE0DbDfJ0PRXzmry/9ArAsWYb9EV0nFNI
 V0fEkrUn0kUXG9DGKUxviqjBAjLyMnFiWHbBZ4mJ5gxXqqN8j/tkONYy+Ag8yObp2w
 G5mkXuuJ/gVHynZtYEktwZ7YBgeI3lJYQfroTBMAJTCijOv0vY7B4zgD7dR1uNuPKR
 u/FUUMciaTX5mPAMhHKeks7NRhMv96IRmvH1KdvrtinJzhiNpMy7gzK39A4YoK5ncJ
 /2AHJNlw8c4SDtxUHbcFugffWLheRJFUprpZ70mSH4AzJIp3pQknO7tOtH8NgL+xVF
 KwYOpcLFQ/Aiw==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net v2] ixgbe: match redirect targets by net_device
 identity
Date: Thu, 31 Dec 2026 05:10:15 +0000
Message-ID: <179869381545.3287.11901277389902523634@kernel.org>
In-Reply-To: <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
 <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
