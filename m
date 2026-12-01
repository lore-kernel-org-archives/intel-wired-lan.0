Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EB6606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 13:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gBOZqxt+;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aWuZtiHb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A529180FA4;
	Tue,  1 Dec 2026 13:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQZzfjfaonIG; Tue,  1 Dec 2026 13:16:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C952280E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130988;
	b=eY73h3BGrZCWy7QiL6Y9TFHwNsgfnFHHLzoIq9B10f2rJvjcq77Mw/oAhv4lVhqHRl4j
	 5WrmiVUAJPyvr7bhisiN1A8rB/rk4Ow5AQv84MB9FpntNM9zrCmtHzlLeoFIwXxoFf9zB
	 UpIUJqacNa/ysIZzjeNcJF9a8zgJv/L8oZMFhk7wMdeI9n4Aa1bEtJ8EAH8jfXotcDf9Q
	 xosbpec/g3fsCGoaxmWBJuKyuMM5U7IKIHBFPURcOW5G3oJ4RHLDQ/PLwcucWFRLnAvBC
	 RCB7nL5eUysUMOcn77ebgd7YBJN7AfWF0pl0ZnO1IwkCSCAjv1t0XKAXKzicsBadqiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kheeB73KBIT4MyFa3nDpP9+Xa8LtU4f0RsUsAgD41xk=;
	b=oDYcl/7O8LrCyf0UVprDZe8ucYh94hJEsXaB2JNWFyrgPc/nf8VBD/3v/j4JDWizp2KF
	 PiRkT/02czA1tqYaD0a0V785/ISLcM/slk2NKOVpkunrYyJfbWJOSVF2kS4EBXEfh6i3C
	 2XHeAQ2bMqrzeqne6N22Cj/ZlQRuRXLTJCLIvMznLBNVcqDBe4eE0UEW9ffQnYxE8imaC
	 NZ/22Bk0EnOz7PtRUSuogOn9cA3DwoCsoFQijVO0E/pfPwFczzMyoXknDKGgUaTkYrVWp
	 oNw4wXyA1Y2ZwV4OHYT+U3zTJpkHpEH7hPoDGDF3FI5mgcUtbwpXvwqb4OS6Z6c4DWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796130988;
	bh=kheeB73KBIT4MyFa3nDpP9+Xa8LtU4f0RsUsAgD41xk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gBOZqxt+wdKbu1/nPdAbO/lBlRXBmRVU95eTWv+IM9wDCp+6BAR4p08EFwUSa15H4
	 Q/UIPl1tqYXvurmD6nFu9JwbR7tA9nDk26LPqZQfXFdboDs0CS8a0nOxcibqaXAcZv
	 HYcXhXOQW2xgPGWTSD9bffTWLRs5esq/Ws7PnA2hh9h423Ih8xGSsKsS9kD28/aJjH
	 sSwbe0URsI6cL+C1xJTARjWuLmoYEvpebrJRujyP+GjHn55Ohqf9pp4dizYpwn6U8k
	 KxHoUqD3hJPiNvaNAogmhgsu3yuoaZCnKEKRJUlYjD0CfB8lz8dVqsFXmdRQ3weae+
	 3/w9gmFpkipIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C952280E1C;
	Tue,  1 Dec 2026 13:16:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 296D1A0F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 13:16:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B62D40116
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 13:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJ8vXSN09tDU for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 13:16:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3E69240024
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=aWuZtiHb
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E69240024
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 13:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=kheeB73KBIT4MyFa3nDpP9+Xa8LtU4f0RsUsAgD41xk=; b=aWuZtiHb26JGww1OHCW4W4LBKe
 noysdC9qrtFPx0I6xFlFWp5prNmDLI0oeD4658SHgaYK6OXCZz8RZJ5Srfbb97DjJjE8oBnAf6X6T
 lTaV9rXvLZLgWouG3FvDQ4w0+3HXauxPvZVeH0SteINVwneZeZ9GA/6UYd4CswR/juKQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xYNiL-002cVs-Mq; Tue, 01 Dec 2026 14:16:09 +0100
Date: Tue, 1 Dec 2026 14:16:09 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
Message-ID: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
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

Nice to see an intel driver actually using Linux networking subsystems
to driver the hardware.

> +    pci {
> +        #address-cells = <3>;
> +        #size-cells = <2>;
> +
> +        ethernet@c,0 {
> +            compatible = "pci8086,2e6e";
> +            reg = <0x6000 0 0 0 0>;
> +            phy-mode = "rgmii";

It would be good to add a comment here:

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
assume you have the switch inserting the delays? That is O.K, but
having a comment explaining that stops DT developers trying to sneak
passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
tree DT blob doing that.

Thanks
	Andrew
