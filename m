Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A16606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 14:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aWkYXBlx;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZRIk2n0P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D951E60B2D;
	Wed, 23 Dec 2026 14:07:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tnqe5Uu0QBjE; Wed, 23 Dec 2026 14:07:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2E9B060B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798034859;
	b=lBwV9fFfERIJNk2oqON2v3FoYRlmrrBzKZvyOEJGTGBITm8eujevvwVVdihyPnCuvQDh
	 ltjpG894E24aEHQ0rEfhsFasrIQySGw1+4O1mFMQd/aqP3gJq9mnI+2M0uE7I7uNOMpwX
	 8g2OtJRP6TnihvFaWb0teoe8K8AXiTKQnoPABPDpR79ZwV3Q6+GRpe3ePDaTUTOShNbQG
	 g2nZrvjkOtfoZFcbmtgA8yf/QcBqDmY9doOk/BK4x+rZOnl/SkjGMMoXqrI7Tuyooxgjw
	 vhI86mXgynQsrZdxn8oa61hYiCrx7rLF1RIrgS5c5egqXALOGBNHcbe5jcVVLAaR4qA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798034859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Autocrypt:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CX67Ads8PYeBrucSeGgg2husPoCUuR28GLAdLwTEUeo=;
	b=sCfdIVuVdawaUBHviFVXrueq+KPySiv5Cwfd8HeJNHCbG9ciIIDGEkC5P+3ibSaC42sv
	 W4frBnEM9rGyxgDxKPtZqWqvwORiug5H0zE8YBXhE1BW60YVEMZnwIlMd/vcB/q5yutUE
	 7y4bNsRnRrHABtWv86XUH4K2SR5rVVQTC4v7T6OeGwsW6TMsGsYa/QMnkamJuHuz440vu
	 RYfxCKWk+bGt07bzfETmpVreHqr6CHOleWhOPvgO9grDFHrLxWmgvk7/1gQjX2ycY9Ox6
	 Wf/qqsHM1QL9m9d8HPM8y5W8rtyoVtgmZYDFVGcv9ZdB56bz4B6vyRMr2SmaDUNjOjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZRIk2n0P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798034859;
	bh=CX67Ads8PYeBrucSeGgg2husPoCUuR28GLAdLwTEUeo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aWkYXBlxhA1gyygftsDQiSiJWcjfQn+ZHhRcYcVVH4JA5hDgtUFAGMXYN6LJIC9Ye
	 ls01uVqwtOvp6kMtxa927yVWvR5OfgE56JECWCebVi/bgZurQjo/ykfX4/vWqo+d4V
	 YuoWz12UGHWzB9Kh30tXivIQSKifzbt4v4xT85mCKKzhSQ7NPSG6uSmWfrCc7eKzFb
	 4LME6r/tzd816JRdaIV80r/wT6pI319tNVM5sDwrq8G8p34fAcZK3TEX8RwoDxtn7d
	 N8qkNL60dHWMBsEZiSEua0ic+BSV8uD2cOz9m+sBAd+P4KSSrW8dvxDy7XoiU94mWP
	 vZWnVdRhHS+aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E9B060B20;
	Wed, 23 Dec 2026 14:07:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 621D8352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 14:07:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D64360B20
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 14:07:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNuFXQfJwqen for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 14:07:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93D8C60B08
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=ivecera@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZRIk2n0P
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93D8C60B08
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 14:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798034853;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=CX67Ads8PYeBrucSeGgg2husPoCUuR28GLAdLwTEUeo=;
 b=ZRIk2n0P1jyp4fE9GuSKm2ZkUqj090IrVxBObcqVCgvT1SguzHlSSsUnRkF6DfeMeKCIUV
 j5JPV+i9Ft9B+/t4akT9OCC1M3mZjd+IqtqJvjmLqLupdb1zQKdeZg672Ynpli5biGSIMs
 d0FjCQYoxERRc0nIaGy1UKNTv9E+Pg4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-290-3NSdVPXRNgiQdnoFAmyAAA-1; Wed,
 23 Dec 2026 14:07:29 +0000
X-MC-Unique: 3NSdVPXRNgiQdnoFAmyAAA-1
X-Mimecast-MFC-AGG-ID: 3NSdVPXRNgiQdnoFAmyAAA_1798034846
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 618EC1956050; Wed, 23 Dec 2026 14:07:25 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9374830002D3; Wed, 23 Dec 2026 14:07:18 +0000 (UTC)
Message-ID: <9705c314-cb72-4ec2-97a9-b72b13adf889@redhat.com>
Date: Wed, 23 Dec 2026 15:07:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Min Li <min.li@microchip.com>, "Nitka, Grzegorz" <grzegorz.nitka@intel.com>,
 Karol Kolacinski <karol.kolacinski@intel.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 "Oros, Petr" <poros@redhat.com>
References: <20261126203231.934632-1-ivecera@redhat.com>
 <MW4PR11MB6984F03386BB443ABE4CD5309B4A2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <7f61b962-b2ac-4aee-b009-559c4c47deec@redhat.com>
 <SA1PR11MB69680E0717A4E49279E3BCFA9B542@SA1PR11MB6968.namprd11.prod.outlook.com>
 <c466170b-6e42-4d1f-a7a5-b3133ac1321d@redhat.com>
 <MW4PR11MB69845D846C389478C2AF50549B5E2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <004a5254-5711-44d4-b982-85c425492eeb@redhat.com>
 <2a064c11-d929-4c9e-ae79-12ae00fb084b@redhat.com>
 <3ab00796-b913-42b4-8897-d55e6061abe9@linux.dev>
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <3ab00796-b913-42b4-8897-d55e6061abe9@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: hild2cfUyrHZjOb7J2rzX1o3QJZwXyyweFJuNdNx9JU_1798034846
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 16:22, Vadim Fedorenko wrote:
> I haven't had enough time to look into all the details, but in general,
> 'linked-pin' will express physical topology of the board - connection between
> ASIC and DPLLs through muxes, right?

Right, with one detail: the muxes are not on the board, they are in
the ASIC. A linked pin is a wire on the board between pins of two
devices, for example the RCLK0 output of the E825 and the REF1P input
of the zl3073x, or the OUT3 output of the zl3073x and the SyncE TX
reference input of each E825 PF. The driver takes the wire from its
firmware node, so user space cannot add, change or remove a link, and
a link has no state.

 > And user-space will be able to discover> muxes through this *fixed* objects, 
right?

Yes, from both ends. From the netdev: rtnetlink reports the port pin
of the netdev, and the port pin lists both muxes as its parent
devices. From the zl3073x: REF1P reports RCLK0 as its linked pin, and
RCLK0 is the output pin of the mux that drives it. A link is reported
while both of its pins are registered. The muxes and their pins exist
while ice drives the adapter, also without zl3073x.

On the GNR-D it looks like this ([..] is a DPLL device, the rest are
pins, === is a link):

                ice                    |    zl3073x
                                       |
    eno1np0 --+--> [mux 0] --> RCLK0 ===== REF1P --+--> [EEC]
    eno1np1 --+                        |           |
    ...       |                        |           |
    eno2np3 --+--> [mux 1] --> RCLK1 ===== REF1N --+--> [PPS]

 > How will this muxes limit the pins> that is possible to connect with each 
other? I'm lost here actually...

A mux does not connect pins with each other, it selects one of its
inputs, like a DPLL device in manual mode. Its inputs are the port
pins of the adapter, as the hardware can route any port to either
output, and its only output pin is RCLK0 or RCLK1. Setting the state
of a port pin on mux 0 to connected routes that port to RCLK0 and
disconnects the port routed there before. User space can set the state
of a pin only on the devices the pin is registered with, so the choice
is limited to what ice registered: the ports of the adapter, on mux 0
or mux 1. Which pins are linked is given by the firmware, not by the
muxes.

> PS. I'm going to be with limit access to email till next year, may not respond
> quickly. We can continue discussion after holidays

No hurry, enjoy the holidays. ;-)

Thanks,
Ivan

