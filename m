Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623FE606A33B
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 14:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xJqAAHvM;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QW/RAisX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FD8860665;
	Sun, 20 Dec 2026 14:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tS2VrlTNKbFo; Sun, 20 Dec 2026 14:39:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 81A8460643
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797777576;
	b=PIzjuzOHicl0EiI8cpXIKQTTvFeBfjkkTMEPPk9jFQG+zPaw0H/3x6qnKRhPIJYMbO2g
	 OzUTpdYeMB4OBrU3B5dSz4gUaq1HM3bjed+RZFZLg5QiNMAhqjv6Ulg4F2DgCoavFBo+J
	 KkjOPoE/Gga25bC2PvAXN9dBsGWCIL1JU16f11gIlxk3yZWFudpc5RMcAh4yedi2NiQe2
	 rGfFzBiQCSzDD62aYqgjo94hxbk6m4b88A0zuwIYrwuXVhJ4XzTcMFO9WCBWMa6zWmgMk
	 slIQT47HPlJcXHRn6nmy8kv+9PzVmokcwBz6xyU2stRfOC8M72bQSM1qoxwvdzPxo0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797777576;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vA+skgM+M6lxjANks9yVgYFS0PEX1HSV+T7VkB3oIHM=;
	b=rVbpWDsHiqlnwkFBTBCzN0qciZLR0erltL3XFJmR1RXiXvIhtAoP+k5LgzDR0ZVGiNJm
	 l3ifWS6pBbQfWOLfK6elsRogjV1ByT7HSy6GFVB3uUo8fWa/BWxThxOLE293Rf4mSdQVS
	 /EeC6V2J9Sh/adMK06Kl5TPv+kLenHNHpOnWz9sHU/F4GS+a4mVB97P6zgioCHWu2rQBN
	 c+iLJZ7odpa96v1zIpgRgpFIg19J+0V6Ima5kAZYBUdGoATH7CqHBxQEI4Mw8atNZISnB
	 LSw3lZ/8fCOnUpnbSCK4LwQXroXMZGeMQPEMblUo2hEu9FEFOUhfO6yKmrqoQQTG8kw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="QW/RAisX";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797777576;
	bh=vA+skgM+M6lxjANks9yVgYFS0PEX1HSV+T7VkB3oIHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xJqAAHvMJFsBNOLeeaeHskJEgki3o2DYuMZQ/V+2csPMIHLg9jH9ynfDEzHL7CUa1
	 GI0qwuO4JW3gD3sZFaSHgrpkpWuJT6no3Y4DZdc92zAm0eCqbtbl3qi6/m88fLCPBV
	 dqGsBzZqpUogkEMk2zgGWdzTKmyATqdpS9YVjhVKXFt7jkLkNV/KAi9YD8k2qJjdjb
	 L7MUNsxWu/SrAzozjhx/VvEfTsHIRMN7kqTA+Tf6ms/moW5IjkK2JJOq2q+fyQZ6qx
	 9tEvq3CayPuL5zebQrHrJlVkfPTW4STI4vYpednrdn6qQxkx872cAxCjHpr29wXZMx
	 RRewqYn1Tw4Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81A8460643;
	Sun, 20 Dec 2026 14:39:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 11DF2F3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 14:39:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EC00D60649
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 14:39:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p3bGhwFkEIoT for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 14:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C15FA60643
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=QW/RAisX
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C15FA60643
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 14:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=vA+skgM+M6lxjANks9yVgYFS0PEX1HSV+T7VkB3oIHM=; b=QW/RAisXJBQGU6CdSLwZzyLkfJ
 NsSxSfgf9hTon3+SQiMzOJ+1OSkc6Blm0dgBpENUIULVrJKKmWq5F0jlBwd19FI9rvwRbRBYpsQeC
 Mt0eJKvr+IhIU0FHI2GFeVfRlikUloS+lPNToG4AezvVrsCJjm4Vn/3cNzdaV9Hli3tU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xfI4F-006FLO-VJ; Sun, 20 Dec 2026 15:39:19 +0100
Date: Sun, 20 Dec 2026 15:39:19 +0100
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through phylink
Message-ID: <51a92ef3-4535-4bbc-8237-aa73728e00b5@lunn.ch>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static int e1000_mdio_register(struct e1000_adapter *adapter)
> +{
> +	struct device *dev = &adapter->pdev->dev;
> +	struct device_node *np;
> +	struct mii_bus *bus;
> +	int err;
> +
> +	np = of_get_available_child_by_name(dev->of_node, "mdio");
> +	if (!np)
> +		return 0;
> +
> +	/* Without phylink, e1000's own PHY code would drive the bus too */
> +	if (!adapter->phylink) {
> +		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
> +		err = -EINVAL;
> +		goto out;
> +	}

I don't think this can actually happen because of:

>  
>  	if (hw->mac_type == e1000_ce4100) {
>  		err = e1000_phylink_init(adapter);
>  		if (err)
>  			goto err_phylink;
> +
> +		err = e1000_mdio_register(adapter);
> +		if (err)
> +			goto err_phylink;
>  	}

You only register the mdio bus if phylink was successfully
initialised.

> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			struct phy_device *phydev = netdev->phydev;
> +
> +			/* phylib leaves the PHY's setup to us on resume; the
> +			 * lock keeps its IRQ handler and state machine out
> +			 */
> +			if (phydev) {
> +				mutex_lock(&phydev->lock);
> +				if (phy_init_hw(phydev))
> +					e_dev_warn("PHY setup failed on resume\n");
> +				mutex_unlock(&phydev->lock);
> +			}
>  			phylink_resume(adapter->phylink);
> +		}

This is probably wrong. There should not be a reason to bypass phylink
and go direct to the PHY.

    Andrew
