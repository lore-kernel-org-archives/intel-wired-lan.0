Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F36A606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=56/s9evq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu5w1ymD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4965740523;
	Mon, 21 Dec 2026 14:11:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1QJwp9JOV6m; Mon, 21 Dec 2026 14:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6DC4A40555
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797862259;
	b=f1EVV5r3+5m7I5z5xWbgsRjARhrKfDSkoMNPjBLwqJuvCDYnkmAIWMty3goDTzP2+aTB
	 IKzYKCcRopiyrTuKwPBjc6AvifvRaymLY4+UOCr70uoXQOtkbAnVhU82Umw8CSULU1atu
	 ZN4jgbmkCxPabphnSxZuaCXP/JBzggozI6zXOs6dQCCTASqopYDXlCGf5XDDNWiXTS/RZ
	 P2FHFKmmmcXznKgt8Cm0z1LlwDmsdeMJfRWTS1lGanJzejafJAlonLgyb7xHRFccdPNzx
	 8pPmaCu7UtCMK5Q0HvUMQC3STo2O5Ad2P3YlHzQK+aHqXln1m3e67Sta7Q6aduKT4gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797862259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=OmMhFcDupsRB1L4YMHqvIMx8ze9d12Ds3n5Fiow/WHc=;
	b=WtTxx3GP+KvPO1/l8gASCvVmvwQ+ZHjdXTpsShhfbOWwingmrH2brktTBWZDq1/ygg5p
	 bQKMedlvbgbLWOBso3Nre8DkAyfckfNkwL4cBWR9cMBOoXJVYruBLcs/Ap1LBdwPTUiJ8
	 n+f9CIhQlxSTq3U0/sy5XsaI8mZ8v63FYLVRnuYAcKE3c3rcDHU/5KvGuxyxIhTjwBhQ8
	 SjdXDOjMJNZ5O6ODhcHmF0rgyGA2mY0bE12Q40jXF5trpVsC4Udi4cmbbZ3hQYCCqGAZp
	 twLtKOpjFh6kdHvqwTdJY908yVtwdjJ1hWeVkum8ruD7cnFvyC0Tv8uz6UiPpadtauw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797862259;
	bh=OmMhFcDupsRB1L4YMHqvIMx8ze9d12Ds3n5Fiow/WHc=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=56/s9evqrtzHQK57VcVQsIZZXt951RKNGDdN2kMZxnnwcFfRymelsElFsw0Hlacnp
	 va66TD8oGirJoWnHv1EkaIr6c4Vk8nGKu21HTEB9cfBXyXcjvxvNByBqcXpd74nSA6
	 CXKIJX7eKVQt1bDHvronj6/YQLNJY+HcmZFiAmyaaOkZQayV7We5iPeEml6xWuVpgN
	 eQOEj0hCWGd8BUKk59fjSGHZ186aI32pqEUDQ2TCx32G+6Zke5ac7Zunfp7MTYRXWr
	 aoQC+yuWSPm9l9ngulGY+9+nSQ6thyyyaezyzB/xAsXZwfNVdl66m+37vY3JswN4S+
	 Ux3xz0oGDPzig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DC4A40555;
	Mon, 21 Dec 2026 14:10:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 525E430A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:10:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 384BC809EC
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:10:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNw5MGpQG_ep for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D279809EB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Pu5w1ymD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D279809EB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:10:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8945A61F26;
 Mon, 21 Dec 2026 14:10:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D99F1F000DB;
 Mon, 21 Dec 2026 14:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862255;
 bh=OmMhFcDupsRB1L4YMHqvIMx8ze9d12Ds3n5Fiow/WHc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pu5w1ymDXtylV0LJa3LpppXEHO6lyXKWZJXVRSwuQCM3XSSCiLcJpWnRVmylkEiT2
 yXsSwTu5URe475C9OK6RXPlYubCPkgxUCtS45GP/3arMiIO3b9KG0FyznKe5Xvlp+Y
 YvImYeFBI7gaNCLn/EQgIS3V7uxhvEBDQe1SYCxUUBwOfZcWKiUgVgHrBYfg36owcO
 GQhEx+STV7woJKZvEI4f+xDItIlE4pKYnQSoUBDeiLP458XR1HGtlygBgB6XJRxrBl
 CZm+i5HSq24i6cyK2xN+SZyz8Y+gfvh3ojRBfFgTq4Kp/1GoYZUrOTkBGCGAt6YTLr
 XVY4C/pva3MZQ==
Message-ID: <sashiko-outbox-281782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ice: replace smp_mb__before_atomic() with smp_rmb() in
 ice_is_arfs_active()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:10:54 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ice: unpaired smp_rmb() in ice_is_arfs_using_perfect_flow()
- [Low] ice: commit subject names wrong function ice_is_arfs_active()
--

commit 8592fb744b8838479eb600a4d1665c1863cbbd78
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

ice: replace smp_mb__before_atomic() with smp_rmb() in ice_is_arfs_active()

This patch replaces smp_mb__before_atomic() with smp_rmb() before
atomic_read() in drivers/net/ethernet/intel/ice/ice_arfs.c.

> ice: replace smp_mb__before_atomic() with smp_rmb() in ice_is_arfs_active=
()

[Severity: Low]
The subject names ice_is_arfs_active(), which is a separate untouched
helper in ice_arfs.c; the modified function is
ice_is_arfs_using_perfect_flow().

> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethe=
rnet/intel/ice/ice_arfs.c
> index 46f4b2940b41f..3b98f911d91f1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
> @@ -35,7 +35,7 @@ ice_is_arfs_using_perfect_flow(struct ice_hw *hw, enum =
ice_fltr_ptype flow_type)
>  	arfs_fltr_cntrs =3D vsi->arfs_fltr_cntrs;
> =20
>  	/* active counters can be updated by multiple CPUs */
> -	smp_mb__before_atomic();
> +	smp_rmb();
>  	switch (flow_type) {
>  	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
>  		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

[Severity: Low]
Is this smp_rmb() unpaired?  It emits a hardware read barrier on weakly
ordered architectures without establishing any cross-CPU ordering.

ice_arfs_update_active_fltr_cntrs() only uses plain unordered
atomic_inc() and atomic_dec() with no paired write barrier.

On the reader side, vsi->arfs_fltr_cntrs already carries an address
dependency into the counter read, and the preceding assign_bit() in
ice_cfg_fdir_xtrct_seq() is a store that smp_rmb() does not order.

Reading a single counter with atomic_read() does not need a barrier, so
the barrier and comment can be removed unless paired ordering with
another variable is intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992657.385236=
8.11740766563124460143@otcaix.iscas.ac.cn?part=3D1
