Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF8C606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 07:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uCUc30sP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2A1Q30i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 380BD8084B;
	Mon, 28 Dec 2026 07:24:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eGM3cWk6kcU; Mon, 28 Dec 2026 07:24:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 765B080A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798442692;
	b=WBvu1unBa8q3wKpDns6UeIqrfPUT325+yggfsik62lKQ2Zu0/1yyy9rGHKE6a4qAr8vW
	 U9X2w3M3lczM0jaEVgg31XwkCbND+4BX5Z7IRTSzMMGF/ck1ihu3+qAb5Ef350b7CIdn5
	 Yw1h9vaxrNcvx4IrOyzo3HXwxCw2600MHlYRlKw9tw/OiMmpex2sXULLi5Hk488Lr4KfE
	 AEpCblKMMyxcwXg/r0t5UruleUUQ4Md9Q3M17eVhkosvkq2dWhWpzpdBms/jVS0uobC5h
	 /EkxLhyvKM+2oTXnvH92UAsaiNTfulu6E+NziljxnS40NNFf1Stq1S2egS2NvnfLGuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798442692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KJ3DZy4gPDQTr9ZOzBcKCSZyrCUXwQFvFdKO9WI1QTQ=;
	b=kcS4euSDGploiMInvg/AjzQe4th1jtmywJD1Zw+ENYPSZ5izlSAvJGpqvNOcF99Wtusp
	 tLk7B11XX3CI1xAwUwIPBiPbxAtCQmk1pFtFgXzaSL6Fwp7DBd4pHP8UMQJ2Mt8hfDEpy
	 eIthKYQPrP0v5kxeC2EU1DHDilbuIzmxFY2lLPJK/LkYl253/758T55ZIKmGOnQhVcAVR
	 w2gUDkZh9+c/BeJ4zusZUH6SdH0kPk4+uvi1EU/QFXnboD/Otla6ZaZoS+aQCo+kOojq2
	 eHUvXC2l660SKzJf+/p0NHOoRMEhmJyvcDIU95TTC5t2NF5498I726O67cetKpP50Iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2A1Q30i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798442692;
	bh=KJ3DZy4gPDQTr9ZOzBcKCSZyrCUXwQFvFdKO9WI1QTQ=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=uCUc30sP5qONWFZDGiq3Rxsv0rfZM2e0D46xZCc2Rtb7N1nMUe/x97orbvPqmuZHa
	 1W1ZPceJZAhBsxI78P3SXvW50vFo5mC8rzxWWxVf57Z6JuTfQe7fseZPtaQKhFPmDy
	 GDqqnRC5jXx10dLapVB9jhHvwiu5mY03Qd3BMBSevrPHcMJfWs4TobErCVI10DZxxR
	 QxOVLgl89AU4Ug9rB9owQXoPmFvpt57RxGNAv5GqArmEP4F5tS/Blrv+yE02G/utkD
	 vIG4afEc1cmftj5gIsovNwXY4Qa7qBcxGe41Hnvp8D02/1ceN88QEoVARjgO/uNQYY
	 s31xLAHUbp1eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 765B080A82;
	Mon, 28 Dec 2026 07:24:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3DB87AA
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:24:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C997980A82
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:24:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ew5g51M7Xaad for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 07:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F17408084B
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=d2A1Q30i
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F17408084B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:24:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CAF941B30;
 Mon, 28 Dec 2026 07:24:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18B61F000DA;
 Mon, 28 Dec 2026 07:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798442690;
 bh=KJ3DZy4gPDQTr9ZOzBcKCSZyrCUXwQFvFdKO9WI1QTQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=d2A1Q30i0w7JXoovrTRQSvebSnowkEeBwygwp10RAaMJjWEJwPMgeFDkxv0KeK8bW
 sTDBtfKdOwSgnPLpGol04W3k/kBUaaJ6OqoZF0fFit+Os4oDZhxeZFQQa/zdouHRbJ
 21dVCU80ZWRbXsBoGev641pgcr3R+FrBhLFvCZqwL4bUhMSREor5/dS/72JB6eMYG6
 qraeJKv+PjKzEujNE06m5+nJ/4xZiD+WUG6nhTbj+FvgIfTwvqNVsVhxVUgxgZuoGL
 YNZdAUr3TVh+3FIyULQHlq2qvHnau+yMZy5LDlY4pj0OIOhf+5I+W9+QXG3ZPFP8aE
 Nhcmmd8MLQgzg==
Message-ID: <sashiko-outbox-290109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] ixgbe: match redirect targets by net_device identity
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:24:49 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ixgbe: missing mandatory Signed-off-by trailer in commit
  message
--

commit d71f024f5e572d5f1928e3292142aa4677dc856b
Author: Jaeyeong Lee <lee@jaeyeong.cc>

> ixgbe: match redirect targets by net_device identity
>
> parse_tc_actions() obtains the redirect target net_device, but passes
> only its ifindex to handle_redirect_action(). The latter compares that
> number with the driver's VF devices and offloaded macvlan devices.
>
> A VF moved to another network namespace can have the same ifindex as
> an unrelated redirect target. The comparison can then select that VF's
> hardware queue for traffic intended for the target device.
>
> Pass the target net_device through the lookup and compare device
> pointers in both the VF and macvlan paths. This also avoids dereferencing
> a NULL driver-data pointer when a VF has no bound driver. The pointer
> is used only during the existing action lookup and is not retained.
>
> This issue was found with static analysis.
>
> Fixes: 947f8a455232 ("ixgbe: Add support for redirect action to cls_u32 o=
ffloads")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required for
kernel submissions under the Developer's Certificate of Origin
(Documentation/process/submitting-patches.rst).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug110.abb=
9718387bc16c1@jaeyeong.cc?part=3D1
