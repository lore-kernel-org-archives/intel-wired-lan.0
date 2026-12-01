Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FECA606A33A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Jprqtoz5;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=V4Xq5GKo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D300608A9;
	Tue,  1 Dec 2026 09:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7xQFUW36k9QC; Tue,  1 Dec 2026 09:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C4D7A60826
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796119036;
	b=tHEXA0S5U4uK8v0ikJgwyJkZy0DXaaZY26XELjvK95J9wJ1C6l75214dlTSp1Tp9dZD0
	 ZaJdsKBUEvBIzUW83wbjlQ73/ErWMAvOoMactJm928/7Di+4ki1mJBoguADig+Eb6pHgH
	 RKRR1X7yzk+RcSkCwu5B2mE7ZLgtVbbd8gGf+0nMBY8I1qSIFscgaKEHtCPuY21b3rab3
	 jwFXRdGk9eqPDJgoRZsXQFK5DMSp9nSc6DhxKTltj9BuMYFls0DUjtvR+SVqGGF/tJTlB
	 Lga4zTILtdckuCz+cmnARPyLXonlBe4IQBjBH0G9KZoHMtVpaWnnzfZjY41JGM6lYng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796119036;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MD-Sfrom:
	 X-MD-SrcIP:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=79YKUq2R+s+z+VHjkvxOABtj7HL9/Wnb+JjYBTxpNJg=;
	b=deuek7LG6HlrGypAJgnV/OrIj054GpeTAGP548vl6N6aP5kkY9NH/xEkqZw7FyaMYf5X
	 InCwinhn3edatoomptibzI06XFXSW3PhqND3HJHxINbhTTD353Q8Y61/wtF0KB2WQYu0C
	 YH8vzNo03wn0cW+y0jXyPJylgYICwu4YtUOK3lKOB5zIgnLkXzOoMvxI/0ozk4wfajtGX
	 hRVOaplm0iHCkS2Y/H3yC5/918jzG40N2Z7TAPyyYsKhD46YeoQLaxDe9PSAjl4DPbRL/
	 DMbs+rOlMYgpB7BQ0xBdRticaUfrmfpIcwA4E+219zvFA2QTv+QL52+7aSBRAK+Mi0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=V4Xq5GKo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796119036;
	bh=79YKUq2R+s+z+VHjkvxOABtj7HL9/Wnb+JjYBTxpNJg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jprqtoz5BvxKDjx9atf4TUpGbr0u9HcrnEpOOZXrMet1qN6+B/QC+2wEryaZbRd6n
	 3MezMAEuLgxrnc5yAMsOhvDok1OjBLwZ7/WQ4gQEKQxO0tiWUw5dDefJ7UwPV3laQV
	 gxjdCSy66gYsEhH7ycnqner9/OmrDbF+DR4HbQCDXpPvtvm0raa6tr3j5GkEEK61NZ
	 TvBPBeeeeBLyDlPrClmVUpbDxpEtTiOgoCLGOHJxpVxmmrQk+d2ELeAfkhcc3kSK0P
	 j2G8nAdvGXD+fQrJx3HmDDD0eg40EdzGAMv1rCpmQy3RuEB8XmoJ2N0zTppYavGKdN
	 YL+CUPaXAD9FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4D7A60826;
	Tue,  1 Dec 2026 09:57:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01602158
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2A5160826
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mmu1bq-HHa5t for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDC8B6078E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=180.76.5.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=180.76.5.236;
 helo=outbound.baidu.com; envelope-from=prvs=md17896dc8d3=lirongqing@baidu.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=baidu.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256
 header.s=selector1 header.b=V4Xq5GKo
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
 by smtp3.osuosl.org (Postfix) with SMTP id EDC8B6078E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:57:06 +0000 (UTC)
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.3.13
From: "Li,Rongqing" <lirongqing@baidu.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
 <david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: =?utf-8?B?562U5aSNOiBb5aSW6YOo6YKu5Lu2XSBSZTogW1BBVENIIG5ldF0gaWNlOiBG?=
 =?utf-8?B?aXggdW5pbml0aWFsaXplZCBuZGxpc3QgaW4gaWNlX2xhZ19yZWJ1aWxkKCk=?=
Thread-Topic: =?utf-8?B?W+WklumDqOmCruS7tl0gUmU6IFtQQVRDSCBuZXRdIGljZTogRml4IHVuaW5p?=
 =?utf-8?B?dGlhbGl6ZWQgbmRsaXN0IGluIGljZV9sYWdfcmVidWlsZCgp?=
Thread-Index: AQHdgW1WATHCckZFOUia6J8DK2GhSLdHUwGAgACb7UA=
Date: Tue, 1 Dec 2026 09:56:50 +0000
Message-ID: <7f5d51bda17c493fae4c1d59a778ecbe@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
 <179611372777.3305.14460916534844535223@kernel.org>
In-Reply-To: <179611372777.3305.14460916534844535223@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
 s=selector1; t=1796119021;
 bh=79YKUq2R+s+z+VHjkvxOABtj7HL9/Wnb+JjYBTxpNJg=;
 h=From:To:CC:Subject:Date:Message-ID:Content-Type;
 b=V4Xq5GKo8fDBj0KLCnImZh4KYgyqaUdZXJfH+TlqJULcvKl0hGStn6xxbRpZdaTIG
 wqrKw7HkaMinFQY/kYV/pJuM5N/VklPQjd1Xbad7XAbNXHbf56CvvD5dZaE+i/VYU6
 WN0hTg8Tst5HVNN7XOt6XT+qU+1rgKbgsyu6ufxEipcpRAGPtQ3UslfG4QWJinVw17
 W+Iq5W+W53Q1Wpn5PUvH9K74Ajj2L6ucZXbKJ1xNwQUSRb+N/7pukymWZekE+diOK3
 uIyLFMbYoz5ryMRbHjwZl30daLihFPXYAkUKWyHe7iZJfNkrp8v0L51StFLtvKYimv
 ++nmYKncFF6Xw==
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+IA0KPiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNzYWdlLiBUaGlzIHNlcmllcyBsb29rcyBs
aWtlIGEgZml4LCBidXQgaXRzIGNvbW1pdCBtZXNzYWdlcw0KPiBzZWVtIHRvIGJlIG1pc3Npbmcg
c29tZSBpbmZvcm1hdGlvbjoNCj4gDQo+ICAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQs
IGUuZy4gaGl0IGluIHByb2R1Y3Rpb24sIGhpdCBkdXJpbmcNCj4gICAgZGV2ZWxvcG1lbnQsIHN5
emJvdCByZXBvcnQsIG1hbnVhbCBjb2RlIGluc3BlY3Rpb24sIExMTSBvciBzdGF0aWMNCj4gICAg
YW5hbHlzaXMgdG9vbCBzY2FuLg0KPiANCj4gIC0gV2hldGhlciB0aGUgaXNzdWUgd2FzIGFjdHVh
bGx5IHRyaWdnZXJlZCwgb3IgaXMgb25seSB0aGVvcmV0aWNhbA0KPiAgICAoZS5nLiBmb3VuZCBi
eSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4g
ICAgcGxlYXNlIGluY2x1ZGUgdGhlIHN5bXB0b21zLCBsaWtlIHRoZSBzdGFjayB0cmFjZSBvciBr
ZXJuZWwgbWVzc2FnZXMuDQo+IA0KPiAgLSBXaGF0IGhhcmR3YXJlIHRoZSBjaGFuZ2Ugd2FzIHRl
c3RlZCBvbi4gRm9yIGRyaXZlciBmaXhlcyBwbGVhc2UNCj4gICAgbWVudGlvbiB0aGUgZGV2aWNl
IChhbmQgaWYgcmVsZXZhbnQgZmlybXdhcmUgdmVyc2lvbikgdXNlZCBmb3INCj4gICAgdGVzdGlu
Zywgb3Igc2F5IHRoYXQgdGhlIGNoYW5nZSB3YXMgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJl
Lg0KPiANCg0KMS4gRGlzY292ZXJ5OiBGb3VuZCBkdXJpbmcgYW4gTExNLWFzc2lzdGVkIHN0YXRp
YyBjb2RlIGF1ZGl0DQogICBvZiBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2xh
Zy5jLCBhbmQgdmVyaWZpZWQNCiAgIG1hbnVhbGx5IGFnYWluc3QgdjcuNC1yYzUgYW5kIGN1cnJl
bnQgbWFpbmxpbmUuIEJvdGggc3RpbGwgY29udGFpbg0KICAgdGhlIHVuaW5pdGlhbGl6ZWQgbmRs
aXN0Lg0KDQoyLiBUcmlnZ2VyOiBOb3QgdHJpZ2dlcmVkIGF0IHJ1bnRpbWU7IHRoaXMgaXMgYSBz
dGF0aWMtYW5hbHlzaXMNCiAgIGZpbmRpbmcgY29uZmlybWVkIGJ5IG1hbnVhbCBjb2RlIGluc3Bl
Y3Rpb24sIG5vdCBhIHJ1bnRpbWUgcmVwb3J0Lg0KDQp0aGFua3MNCg0KW0xpLFJvbmdxaW5nXSAN
Cg0K
