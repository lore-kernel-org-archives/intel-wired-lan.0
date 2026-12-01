Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F440606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 22:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZYpvlV5w;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1coOxAvM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 178A081EBD;
	Tue,  1 Dec 2026 22:16:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J76TisPkC8y3; Tue,  1 Dec 2026 22:16:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89E1B81EB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163404;
	b=LfqZuhiux4tz6ZXkZiSpTkEikWz4spaTcWt87dcGk21IQHnKiEIcUhPoSw/BEL2B3I42
	 L93aJAuCEBMir28Ir+PQ/iZAkLicUZXMQcRoMlF+O4Gj8PEQoHjISSOpkptiRxSR4Nuco
	 dLbltlMVaRYcbI3spuv2ghhme1T0gDddEo1vgu4YNh3HV+PRidPLTq04l7n4vGDugM2zE
	 NGqNEPNYQ/ywZGOn/nBowKHsqbgZUY6indog8FXv6oAxB5O3/V+5UUPQv4e+JOvcxgcYF
	 7k7plLsou3b7nEVfFIw0VHPDqYQvJrdbZZ9W9W5oELMJd2sjoeZedfhHXMMbI8HlAmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4zWqPwAxu3ZpLcSs1xEir5qo8JhPx5zMLF92VKJbZO4=;
	b=SzoE3UjGY+dB0azRCgJBk8/fFWB3TN0fGWOZmu+PIiL9nZP6KYE/VhmHzXR835yahth9
	 C2b3LXR+0WyJUZ3czgbool/YTylwW+tcVnYtiIdRRaRDMis1MwfYCk2BvvmsAM+4rExPe
	 JM5C8kLuZzfw6eZfFCXdzEWTDUoAKujcy9KyEA09xhojX8jC4A9mVgmcel8YMqk6+LTe9
	 IaYwl/KV31dutF2jkbnNCLknteRFzw7hIz6LFNtmFyEbCmWz1sYMrIPGAxxu9JKCTkacj
	 CxAzALIasww4OEIn2VRZJgSEJb/QaS1MEMz/qhdiwyDeeilx3Rc+hp/m68OgiOqyzwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1coOxAvM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796163404;
	bh=4zWqPwAxu3ZpLcSs1xEir5qo8JhPx5zMLF92VKJbZO4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZYpvlV5wazuK9IXvqRJ5bE04w/l83Av4uwBTQZDlbAsmrgIYx/AZZQGw3doiwJjf2
	 OV1n2Om11ufu4H6gbv7OnP6grHyn4PjydiZ71z+Thy7Gc7G3b83n3K9FXyxaNNf95h
	 7c1A2iMr5PV/0pIpETBPYQUJZXMOoQlM3JQKHUfT2V4CemKEfWPQny4BoTknmdVoNX
	 bQ466pd2idozAA3yOO7IrsAu6IhCiFAImQzfKq3m47FbKZXxTaVvlbzAedSIJvZ5G2
	 CzHaPHp90a/Utp3JdpBjAJN7YtIEGDNhqJC5+AUN2K0g0MpaxkZga8OB+pnxv2YBaz
	 1J/q/jF/kfIxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89E1B81EB0;
	Tue,  1 Dec 2026 22:16:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BF80AFC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:16:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8DF4981EB0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:16:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0WXipkuyc23S for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 22:16:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1374481EAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=1coOxAvM
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1374481EAE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=4zWqPwAxu3ZpLcSs1xEir5qo8JhPx5zMLF92VKJbZO4=; b=1coOxAvM7Z55nU/DgHjYyKBbJZ
 47xwcJb6L1jMFZBw2zWMJSal9Et2KuI5l+jsHIgNF4L1ZCJ4Qem6YCe0o8ZITPBT4dsKxZs7SK2od
 d7de39QsFi9xKbsoIdzIKq2utpUT5yR2HUAw5ak6y47czw4w5NG9Yr5jg3idwERz4huU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xYW97-002hOX-CL; Tue, 01 Dec 2026 23:16:21 +0100
Date: Tue, 1 Dec 2026 23:16:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
Message-ID: <0fce2af1-966b-4130-8325-646afb332961@lunn.ch>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev>
 <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
 <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:32:14AM -0500, Joseph Telaak wrote:
> Hi Maxime,
> 
> On 12/1/26, Maxime Chevallier wrote:
> > Nothing mandates that the PHY you've attached to the MAC is driven by the
> > MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> > no ?
> 
> Right, the PHY can be on any bus. The one limit I would keep is
> registering it only with a fixed-link or phy-handle. Without either,
> e1000 still drives the MDIO registers itself, and the bus would have a
> second user. Does that sound right to you?

Normally you just register the mdio bus. It does not matter if there
is a fixed-phy, or a phy-handle. The hardware exists, so lets drive
it. It could be some other MAC has a phy-handle pointing to a device
on this bus. Or there is as switch on this MDIO bus, but the conduit
interface is some other MAC.

In general, register the building blocks, and then leave DT to
assemble those blocks in the shape of the hardware.

	 Andrew
