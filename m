Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F013C606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 02:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DvPYKPAR;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=EkgurHm9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2E9787185;
	Thu,  3 Dec 2026 02:21:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P7VfyuxBci9z; Thu,  3 Dec 2026 02:21:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B463C87184
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796264472;
	b=m1E3ous8FSQYxUjMLQHpDnvGfiGvyREeZNogUflyOWd6nsHVQDAUX7Js1ZZvlHQVy0nr
	 E0ZQGqJhpO6zcDopT5UROiKWpD4lM3KJKxEmxKhGYRlM/BLtEP9sII3mCWGX1AY9obHtJ
	 GUZwZkdiP/RiUxb+NtHdsSy52y73lKamn7scOmb/mesAes6zBeD0Q07AyP0KkL3IC6JvS
	 kyDeoTpQN2xUutDxcrBYRMxZ9fJBjK2WS4jQE8uCyYn6b1uW3XOg6uj3H889v28xp/72K
	 h8IlUo0ab0iOC3g60ZPtycdW/41lCNO+MTF+HRN7smjTW/x6jfaK1FAPx2Oc17L+Fqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-MD-Sfrom:X-MD-SrcIP:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mIvoblLPx6pciopTTZq6ESWso9RL3vCb6Ju/UxDBIn0=;
	b=Z5qFHpv68uQnYnNyYTSpd36FGvfnOnI6LIZgxKgBnieKa22GGttIJqtYT0bvLVaVC2yq
	 9ANI7mQ4RpR+o0ahVE9eysvRXr8Ziz6Iux//xpAOomp2c1DUI2MqnRV3vJiLV1IXQzRiK
	 yngOEEQy7g6lpAh2dxzdEAqeHxmQk7w+vD3HaDJckdUMb9dHaJlOC8VCgFCRbP4BPBDb7
	 6yOvZOcxyUtWrnlz7FYf6XmluNcYHOZm/rCUPM2NtInmdQpArtZU5mmJ9a9XtPNQZlWcJ
	 iGBahwrpngkWawqRJ+No4/ZMr7dg7WmggMBZIl5/eAmdTGWHFI1o99Y3sfQc1dcBcdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796264472;
	bh=mIvoblLPx6pciopTTZq6ESWso9RL3vCb6Ju/UxDBIn0=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DvPYKPARDwClpk2vU9M5BR1QRLKKlWeAd8w0zAfh3jcEfK+743+VqNieqJsNGkHd3
	 lRRyxg8IZShQLp6ExUdKeG8eqnbglutx42gildQURzEt7/q19yvIYAyG/nUHBswaCO
	 FevOriKvYW56/FTpMhq/KsvujC3BxSZLTCdduAcTBTJoOBGiUl8NW3E6C3bU8l2CGF
	 CnAkmLF0yRNleJN24oJBqexWJuNS+Ei/BkV1M3ZYKJtzJOeggCAkgb9hjNTnVrrQsX
	 p6lKTREsD1ydU9/wjagIQjCTXc2ShWo/HAYPR2ZO+IB1Gwi6k2S9LZiamutd/kcI4d
	 dR8KlUEntMq7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B463C87184;
	Thu,  3 Dec 2026 02:21:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C04C2C7
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:21:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5225F403FA
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ly-DG0TN-7IX for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 02:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ED85C4009D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=180.76.5.236
X-Greylist: delayed 125 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 03 Dec 2026 02:21:02 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=baidu.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256
 header.s=selector1 header.b=EkgurHm9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=180.76.5.236;
 helo=outbound.baidu.com; envelope-from=prvs=md1791e1ce3b=lirongqing@baidu.com;
 receiver=<UNKNOWN> 
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ED85C4009D
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:21:02 +0000 (UTC)
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.14
From: "Li,Rongqing" <lirongqing@baidu.com>
To: "Ertman, David M" <david.m.ertman@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Machon
 <daniel.machon@microchip.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
Subject: =?gb2312?B?tPC4tDogWz8/Pz9dIFJFOiBbUEFUQ0ggbmV0XSBpY2U6IEZpeCB1bmluaXRp?=
 =?gb2312?B?YWxpemVkIG5kbGlzdCBpbiBpY2VfbGFnX3JlYnVpbGQoKQ==?=
Thread-Topic: [????] RE: [PATCH net] ice: Fix uninitialized ndlist in
 ice_lag_rebuild()
Thread-Index: AQHdgW1WATHCckZFOUia6J8DK2GhSLdJ2puAgAC7a+A=
Date: Thu, 3 Dec 2026 02:18:49 +0000
Message-ID: <c617db10426b486cba5ee60332ffc9f8@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
 <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
In-Reply-To: <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
 s=selector1; t=1796264331;
 bh=mIvoblLPx6pciopTTZq6ESWso9RL3vCb6Ju/UxDBIn0=;
 h=From:To:Subject:Date:Message-ID:Content-Type;
 b=EkgurHm9En/zaea01fH4MO+S0C4U6k3ZND7ViI/jgOmbfyj6yvi1a9x27y+y8tPEG
 cdNKMZnpfG+dEEQNFtgOOq2pIdW5xVpcDNUYjKh3k5wpgoFIwP3pqxdNjVNLRXIkH7
 GoXWt5O7CZ/uEzJufpveBRn0fSu7JIkw2QQWv13XiVh/21DC2R2jgFFUk0mVg0osrY
 gv7TEg4JPJE7DrHrwJMW1UPpv7gotU3WLDGgb4FQrEA9kD9HzxlWfbhNBvNZpsO5sQ
 7k0DdjpPW1okX86p/VuLc/FR7L26jl07Pq3zVq3GERu6LKUy03m93HYorLm8Yj0nDi
 xXHgjiZ/SYNnQ==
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+ID4gaWNlX2xhZ19yZWJ1aWxkKCkgb25seSBwb3B1bGF0ZXMgbmRsaXN0IHdoZW4gdGhlIGxv
Y2FsIGludGVyZmFjZSBpcw0KPiA+IG5vdCB0aGUgcHJpbWFyeSBpbnRlcmZhY2Ugb2YgdGhlIGFn
Z3JlZ2F0ZSwgeWV0IGl0IHVuY29uZGl0aW9uYWxseQ0KPiA+IHBhc3NlcyBuZGxpc3QgdG8gaWNl
X2xhZ19kZXN0cm95X25ldGRldl9saXN0KCkgb24gZXhpdC4gV2hlbg0KPiA+IHJlYnVpbGRpbmcg
b24gYSBwcmltYXJ5IGludGVyZmFjZSwgbmRsaXN0Lm5vZGUgcmVtYWlucyB1bmluaXRpYWxpemVk
LA0KPiA+IGNhdXNpbmcgdGhlIGNsZWFudXAgcGF0aCB0byB0cmF2ZXJzZSBnYXJiYWdlIHN0YWNr
IG1lbW9yeSBhbmQgcGFzcyBpbnZhbGlkDQo+IHBvaW50ZXJzIHRvIGtmcmVlKCkuDQo+ID4NCj4g
PiBJbml0aWFsaXplIG5kbGlzdC5ub2RlIHByaW9yIHRvIGFjcXVpcmluZyBsYWdfbXV0ZXggYW5k
IGNoZWNraW5nIHRoZQ0KPiA+IHByaW1hcnkgaW50ZXJmYWNlIHN0YXR1cyBzbyB0aGUgY2xlYW51
cCBwYXRoIGFsd2F5cyBvcGVyYXRlcyBvbiBhDQo+ID4gdmFsaWQgbGlzdCBoZWFkLg0KPiA+DQo+
ID4gRml4ZXM6IDM1NzlhYTg2ZmI0MCAoImljZTogdXBkYXRlIHJlc2V0IHBhdGggZm9yIFNSSU9W
IExBRyBzdXBwb3J0IikNCj4gPiBTaWduZWQtb2ZmLWJ5OiBMaSBSb25nUWluZyA8bGlyb25ncWlu
Z0BiYWlkdS5jb20+DQo+ID4gLS0tDQo+ID4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lj
ZS9pY2VfbGFnLmMgfCAyICsrDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykN
Cj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNl
X2xhZy5jDQo+ID4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xhZy5jDQo+
ID4gaW5kZXggMDhhMTdkZS4uMThiMTFlZiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25ldC9l
dGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xhZy5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWNlL2ljZV9sYWcuYw0KPiA+IEBAIC0yNzA2LDYgKzI3MDYsOCBAQCB2b2lkIGlj
ZV9sYWdfcmVidWlsZChzdHJ1Y3QgaWNlX3BmICpwZikNCj4gPiAgICAgICAgIGlmICghcGYtPmxh
ZyB8fCAhcGYtPmxhZy0+Ym9uZGVkKQ0KPiA+ICAgICAgICAgICAgICAgICByZXR1cm47DQo+ID4N
Cj4gPiArICAgICAgIElOSVRfTElTVF9IRUFEKCZuZGxpc3Qubm9kZSk7DQo+IA0KPiBJIHRoaW5r
IGEgYmV0dGVyIHNvbHV0aW9uIHRvIHRoaXMgaXNzdWUgd291bGQgYmUgdG8gcmVkdWNlIHRoZSBz
Y29wZSBvZiBuZGxpc3QgdG8NCj4gdGhlIGVsc2UgYmxvY2sgd2hlcmUgaXQgaXMgbmVlZGVkIGFu
ZCB1c2VkIGV4Y2x1c2l2ZWx5LiAgSXQgY2FuIGJlIGluaXQnZCwgdXNlZCwNCj4gYW5kIGRlc3Ry
b3llZCB3aXRoaW4gdGhhdCBibG9jay4gIFRoYXQgd2F5IHdlIGF2b2lkIHVubmVjZXNzYXJ5IGxp
c3QgaW5pdCBvciBhbnkNCj4gImlmIiBjbHV0dGVyLg0KPiANCg0KT2ssIEkgd2lsbCBzZW5kIGEg
djINCg0KVGhhbmtzDQoNCltMaSxSb25ncWluZ10gDQoNCg0KDQo+IFRoYW5rcywNCj4gRGF2ZUUN
Cj4gDQo+ID4gKw0KPiA+ICAgICAgICAgbXV0ZXhfbG9jaygmcGYtPmxhZ19tdXRleCk7DQo+ID4N
Cj4gPiAgICAgICAgIGxhZyA9IHBmLT5sYWc7DQo+ID4gLS0NCj4gPiAyLjkuNA0KPiANCg0K
