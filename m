Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F198D60A260D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ejL8560W;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qx6EXVEA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD2664056B;
	Wed,  9 Dec 2026 15:31:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xk6wBsg1uvoG; Wed,  9 Dec 2026 15:31:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DADA740578
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796830294;
	b=iJhEvRFMFUIhUMD0fY5mmBKD3Pcm68gl1/f4CyOJAznF6ZS65nxVvEU76Vc3OuxbawnJ
	 YTgxsqkVUfmmEQFkpumbxfYss0/mmDULPczhO9hxmS8XHu57kSyDz4dReMOZ2QMkqw7Zi
	 tLQuOUNjzpZFto5g5ncAOmx0JkdbZBVsg1t4KyvPHAwEIdGUo2O2I+ap7bPy78DPDo1S4
	 1SKgAGpX3cWXKMN1dPrGI7ev03pZEsWaNC4O6ZpZmMQwyOSvyU9ndm467dwN1ZTDhFX8z
	 jLbt9O/NddE+0iy4IK1HC/P5KgYc4NINB6FRlkiZ0XJ02I16oo4f9+fCzHB21u4LziQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UwGsRh9mQPfp4cbwxJjvFqyTBVHw/4QpUIKFsCuZnbQ=;
	b=S3jYymeq1lraGfwMVKF1gPBXlRnTYc/VmDTyfVI+xIwxEhqXBs+PY/Z/5Uc5rRtQ5AKh
	 Bo7Y2RXR3sZqozFT9ahvlSQmHZ9EMsh0hLxjpjC1cXzMjnEKiCnoDKY7BKz2zVm2OB6vK
	 MfyqTHbQP9lj2uS3uJdw8tNMnDL4wiSrVC8sPEH+RMep8muF+Z5QbPykY9ObWuqviJWen
	 +2P0jWu1/BxOOhX4aEAuE0T+zdxSUTuHIdgVFfsJSPkKiPW/rsHjInhsTv5WlJF+kdTw0
	 dd9UY1mkt9TNJO9RnBeLPn5VDDSqrZ2KiVawqFNOthEGnTISrbUpwjwj+u3xfvL5xag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796830294;
	bh=UwGsRh9mQPfp4cbwxJjvFqyTBVHw/4QpUIKFsCuZnbQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ejL8560WyRPzh07Sa2DW8Lu2Xur0GwQOdtpz+jbO869WWo/0gtnruaXreX7gsMWff
	 BbR9Ghvv9G1jIDEVarC3MIFeevbfh4UcZa55GoeW6MGYJFx1aexjz/ROWD54PFObH+
	 M+i8pme93qz0djbL535Ln2PEgG6eT/fm50CCFnfuhQsB3egomqtM5pMDfQl2nWpfa8
	 y6Qz0jC82zVsHPwiOTfVtzKkm8plsFQ7lNch2VeTPUm7GHCo4wuImGnAyXmc+LMLGi
	 GH9TaPZvXUZAzLmmQnojQaFM8TFLfD9Fp8GKaN1Ji/316jn5tY2PVl9pl2NvIClkrg
	 zpd7+8EDg2MKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DADA740578;
	Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 481C8372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3930B4013E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mq_IUKayfv6C for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:31:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A663D40144
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=Qx6EXVEA
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A663D40144
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:31:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 4974E4E4192F;
 Wed,  9 Dec 2026 15:31:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1E43F601DE;
 Wed,  9 Dec 2026 15:31:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0C1D811ED1BB7; Wed, 09 Dec 2026 16:31:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796830286; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=UwGsRh9mQPfp4cbwxJjvFqyTBVHw/4QpUIKFsCuZnbQ=;
 b=Qx6EXVEASW2cwv6XE2tL1aONY7HxMtuVp0g1+IHSBs4fw9IHwjRJEqgDHptwumSfikkAS9
 gkPHCX9dYD7yaUMK2ZSFpgLf+JfxldoDHfzlTVpMh3odlQt7EXJD98/otZwNuN6m9lj/uT
 B8kOWBM/8sCaGYx4rIjGy1SyG8KE2r2ksLKGAnOxtGm8rtqePxg/YlulMsNkI1MtCgUGEI
 qHeIryQsr8P+hv6ChwdfYNEZgdAmv3jpNS9gb+OdLL2VdReCLqY5KgG/M/0k1xaTUAHu+p
 +yRK2gtuWdlDLp6D/25muGw8Cy1ebotZWdQT2ka9zZp7zmsRXXBURXsumTIzrw==
Message-ID: <45728145-bf35-4d60-ad09-9ea27cc98d8c@bootlin.com>
Date: Wed, 9 Dec 2026 16:31:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 2/2] igb: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
 <20261208151945.33686-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259029@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-259029@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 16:20, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] igb: inverted pause advertisement mapping in commit message
>   example
> --
> 
> commit b1fe9a398134646743a45e12a417aa1ab3285658
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the requested pause settings when pause autoneg is on
> 
> This commit updates igb_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is
> enabled.
> 
>>  - locally, user asks pause RX on TX on, autoneg on
>>  - We advertise Pause + Asym
>>  - The peer advertises Asym
>>  - We resolve to "rx on tx off"
>>
>>  - User changes pause settings to RX on TX off
>>  -> this is what the HW already uses, we skip the reconfiguration, where
>>     we should actually have reconfigured as we need to update our
>>     advertisement to "Pause" only.
> 
> [Severity: Low]
> Are the Pause and Pause + Asym advertisements swapped in this example?
> 
> In igb_get_link_ksettings() and igb_phy_setup_autoneg() (following IEEE
> 802.3), e1000_fc_full (RX on, TX on) advertises Pause only, while
> e1000_fc_rx_pause (RX on, TX off) advertises Pause + Asym.  Changing from
> RX on TX on to RX on TX off therefore updates the advertisement from
> Pause to Pause + Asym, not the other way around.

-ETOOMUCHPAUSE, swapped indeed. bah.

given the confusion around pause already, it's worth a respin :)

Maxime

> 

