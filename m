Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF100606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 11:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=k9asVorP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=VyL6K1wU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89097406A4;
	Mon,  7 Dec 2026 11:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOUpCPGvZG8R; Mon,  7 Dec 2026 11:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF06C406CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796643089;
	b=YvwXUvJP+Fc+wMcvho13bicnmj2D91H2Ho9ephWe++aHWzbSRQLrlFMAp3XN5xO0EuM6
	 9Ni8U42Fc5Y+C1J/5RrrSgHF79bXh70DUOuZiFzcgO4W0uETs0FtqNk92c+OnOXf7nTym
	 3zLbnryd7JS7Gio7hyZK6MQYbr9UGxBzEqAX4XNonLfiX+97ks6BQ3mSa804olYXET9ir
	 O3kUVxr7LfDTCS2YB7zt83g/d1mkL2qIBsGIRa/5K7rzVNFfgsN/iqyU75KsOeCn3+zJH
	 Lu9H3Rn/26nLNnFhXlUtXSux1NlnsvNPEjLJ2qbGOGSlGWGr0jiWQg21kGT5Cnipm0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796643089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=PUKXVf7Kmuz9wT2ZugGQGGVD2oW4juTJMVcoztX1xPI=;
	b=i0U/OjMxENsq9IFYkVbvQQ9HSgowtqS8KGDrPRppshH+lnZgjhVFjIXpnUIu691C7xOz
	 6MIPdiCKk6OHYllNzmtZuDhAmNmZULbiubGojmdkACci+52FAXQKeB2z98nm/q3jUlA7P
	 +jKOwsZVqiG99jDRL1aGWyhNjb5/zrAVO0ogj6pagKUqRJz5QoOAKq4YmlMlg0ljIRMie
	 TOb1B6g/IVz/NGeCnd5fLxxGQgthaF3MlMdrjeJhcwQZvr5jibA9XGRLd9xmz4EC5mjj9
	 WtI0Fs5E1IH4/HynTYnmsbs2lUAigY4p5OVJ1ncEpIW/gOM7swcQD3kfgsa0g1w3Euw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796643089;
	bh=PUKXVf7Kmuz9wT2ZugGQGGVD2oW4juTJMVcoztX1xPI=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k9asVorPgGfnkFcIA72UryNonAy4c9A51s5pwl2DIwiwHqiDiCpHvlihgHKnB+JJa
	 m/+jgX2pbzG/QW1X0p7+2CwBe4fGr/A8Y+qVgXVPcJ0AFBL1b05IYYuTJqRXREJMv3
	 Jh8v8XeSi2oLN1OC/jphzGUNqgdYa30p+YLNr6rYD0/q1dOjczrupsGJQT/3UKw4Eg
	 Eqd7Yw+jOopyJOggRrG7b8SIV8dxWUjoHsNWH1fJBY27fDasA+5yXQYdgqsZhIJIn6
	 nkkp3MQjLH0Mosg/k+Ik4IOTySLLJRbqM8TUyT5t9vF41ycMgpiIKa9eJa7ET31maR
	 dQGoFOPTjRuyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF06C406CE;
	Mon,  7 Dec 2026 11:31:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CC452FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:31:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F1FF0606E9
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:31:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j95uudKVJ6SF for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 11:31:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAF296070F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 07 Dec 2026 11:31:25 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=VyL6K1wU
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=794ba5b45=daniel.machon@microchip.com; receiver=<UNKNOWN> 
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BAF296070F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796643086; x=1828179086;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=R7sJf+FoYEpZl7PMlowZmnvONvaZsN9Rwx8klMq/dbI=;
 b=VyL6K1wUieWFEAlTsshkTlQ+QGfhs/lrKHk2RLRJc60EbCqf1s5PB5F/
 zSHj5mn//HrS42APO9ktsNylnJjhxQjukBDVR8W97UxFEhxt878iPqvTB
 0lnCb9eNMJS+wTzTmm16zc0eWY71sllRqW8yMXdcqTUN3C4DGgMEJG5No
 GM0AMVVkhcS729JWs65et8nugMo6+1BvCILcg/MHSjLFvoyTsJ7AVxrcl
 PinVSoZTQtv8c8jf0dbpGZLChelKNHF2Bi0rDdEwpShbC82EkZMy4/nPh
 nMmcDNpAxkS5+rJyUR2bB1ms1kY+L+5IL6lm9jRYCOmKz5b22Dh00axuJ w==;
X-CSE-ConnectionGUID: eKuAnwckQZi1dqoo7Bi4Mw==
X-CSE-MsgGUID: GvR81/awSA2feD00z2b8HA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; d="scan'208";a="234575440"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 07 Dec 2026 04:30:20 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 04:30:20 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 04:30:18 -0700
Date: Mon, 7 Dec 2026 12:30:17 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: lirongqing <lirongqing@baidu.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
 <david.m.ertman@intel.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH, net,
 v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Message-ID: <20261207113017.cw3ghm4neg6cawmh@DEN-DL-M70577.microsemi.net>
References: <20261203081338.2175-1-lirongqing@baidu.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
> 
> Keep ndlist local to the block that actually needs it and build, use and
> destroy it there. This removes the need to initialize a list head that
> the primary path never touches.
> 
> Found by code review and compile-tested only
> 
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
