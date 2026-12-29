Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B863606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 23:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=184n89WL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8tBnqX4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31E7B403F5;
	Tue, 29 Dec 2026 23:06:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S-z23t5dSJou; Tue, 29 Dec 2026 23:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9A1A14052C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798585611;
	b=LL3nGkKkyCaoX8SJB0ciEXUkgE2jIkwb8E0teEUWFx3aK6V0U0UAMktVqXsOMDDLkiks
	 DSZABZlBRvz4GwwxoV6SWnwa1aRfHbOsPdb2+YnKTVwpwfGuRhQE6Jj+mLC1CllDDVOlv
	 Osfpw8JijcMfjebvG8cPidRkAAkyzZUQLaSaYdfhRgHCgW1rl+0xxy1O0mOTIN5NjOE34
	 +EY/wb9ZLSTPAKTvo/PfD0RWIEG+xECa/BZbnF1zAoy17EQmhdV55itXwWyul7TrfQ8UQ
	 2PLx3oV4JsaTaKjCwF4VdhtP2QaMjuvJZ6g5fXXrtq3TgmFLeQOzq6zyFLKD3X9wAAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798585611;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=G6H6RQrX1/V95rDbGRX73bZWIux3cddJZyT/HVO1oZo=;
	b=S2McqpVySxdzEXY2lIV5aHXC0bGiG+K9+x/6GiYcf/eQfgEP6BkDQM7ZkF7Z+nUfEca1
	 +2ioarrX8WyW7/MRYZwc4ndUcbuGX6AmxqHBkqBV5B4r/MNe2gJ6tDVoRLK1s3hQlXxP9
	 0fDkkuQkKLll8vKvMX0CV7Sm6pWpohtvVTRjCRSKvmuV0b3pIcdx3GXQPj2UYLeDl/nvm
	 0fyJDvLekVMe9An9wpmMZw4spEDq4oKGrGRgpA2+NNmvIIAGP0364X3tWMiDOSdXU5Ic3
	 WfU+F9oIPiEhzV6bZKyEPDRNYqfCfrJBFBUid2zmsv0iuUuzjG/Lf6FLvxFrXp4x+bA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798585611;
	bh=G6H6RQrX1/V95rDbGRX73bZWIux3cddJZyT/HVO1oZo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=184n89WLi6Zu8OihFXqAnvLoEDvnUD0Xb9D7zgZ5PaXsvY0VStLqEXeck2eSBuZ4M
	 /CH7Fcm2P6xuLN9pfpc4ZEI2aPym2VVDM9mq4clqWhAKQG7H6rZGMfjkNzLdpZ9JKp
	 rPTCqsfL1/kuOEs9AHZ9U5a5tvFoseflClXSkHPH0XD/8HgKRFgGB2xVP8/Q1WnHvN
	 xIbgvDdAPgq8bj1bu/loMv59Xi5FRNMaPgOKxE78kHkNKty933xPBqEpTjlS+fBDBy
	 LuPqoQOK8UBG/XDC9Iz0Dza6uIH24mbUsPsBChAatXQD2yi1F35KEZCQJDxICrl8Ss
	 CoGm/MIFPIyEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A1A14052C;
	Tue, 29 Dec 2026 23:06:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 239283F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:06:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 212A8805C2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:06:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2-ieDpJi77Z0 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 23:06:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 876168053A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=U8tBnqX4
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 876168053A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:06:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D22760628;
 Tue, 29 Dec 2026 23:06:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7041F000D9;
 Tue, 29 Dec 2026 23:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798585607;
 bh=G6H6RQrX1/V95rDbGRX73bZWIux3cddJZyT/HVO1oZo=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=U8tBnqX4jJMgGUtrJFXApn/CWxFFMaCIoEETJu+3PQmUmShx7HQr0JWQKoms0Ua74
 HSRYXnhBM/zsFSW1GqLRSnrA61zt1dkmj3p0J8X2Q0JW6UaMtynkGT+/MqF4NkNlTr
 Z10qsAzrDAmIjKIzxFLbjbm9nTXZVnEToDD6nFsW3xuiMjsPNQD5HdHG2gfL00ENSU
 sV2o2MfjTCEqfWoj12YZ+iHOKXcDNfSJys42xxPlAXl5AkAf+o5jTjWQnWRMBoZE18
 DBl5y24Fq8h37GRX40i/dtSqxUGV16Sb3M78liTpsnuN47mbbnTzG6XrRXkyQv6kyW
 iqTNWymB8hBOg==
Date: Tue, 29 Dec 2026 15:06:46 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and
 clear tx_buffer_info
Message-ID: <20261229150646.473b03ab@kernel.org>
In-Reply-To: <20261219024331.2242918-1-0xbeac@gmail.com>
References: <20261219024331.2242918-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 10:43:31 +0800 Yuansheng Yang wrote:
> Subject: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear tx_buffer_info

This is now the oldest patch in our queue.

Intel folks please take this via your queue.
-- 
pw-bot: au
