Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E88606A333
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 02:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XFHYfxi2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnycSsjb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E791284D44;
	Fri,  4 Dec 2026 02:41:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id his9PjEOjknd; Fri,  4 Dec 2026 02:41:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5675C8523A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796352103;
	b=ZcVRrs/rogCX7oXL9R60tnORSaTjICV64gA3leN6CcZLuKSOuUHyGXdmzfAZN87C7HtS
	 2P94HHGpRI2nXi0M6Z7elugj9uRah18dXzTACJqPt9ipdzYTrZ65RpZv9gOgz/BN4NJhj
	 ZlcCFLBWFArptS3FJCamtOXFpu/K3qv2+YEuK7QeHsBw6/BvgURDAlRNdXwxCyq35J0um
	 1St9ze6p3i8u0noxZkuk7eORFMGzSt5QiiW53SgKGeW1FZ0IMa6coeiNAPf8CCw+s1Pxt
	 c5CbIhUB0aE8AxKepQzOLdji+mT45SeQXv6xYDXZh/0asd8yKXsesjiQwSZvHyjDdfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796352103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
	b=HQL/IIO4z6GrMv6nOAJfT9MSawMaxE/quBkOQNEV0MfT36yHy9eIiK2Kq0WbZ4BzFxT6
	 YeTUYeD9U+LBlY//JgETTif25ebsH6qBI6khXXgwiXwTrsDMoxkU5Ghz8cWUbY5QHttjZ
	 1SHhPN+aHiIAnqgT8neJ8JN4g6hM7DSlaQoOJzD4Afu8uChTpeS4iVTP/fUSE8rhLgxNI
	 HPGdy22rTmFdMFi3NOXBxBcjRXXitA3C4mtJM6mFL2OyuH2gHxtWR/8zFokabH8gC275c
	 wugszRgeBrFKfRL2ERCUWppbJkCLYOrP9uOvn0HUALD14xq6w/aHaJh4mO55YQSGeIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796352103;
	bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XFHYfxi2y33qVW0S4mIhzlXfaTwsrbWcrw0oRwqn7O3iTMOuLX+jYohK73b59H0zE
	 y/+B5phsTTvZ8U3DmrTXwWBrJZ35iTva/Pp135OF7lNupuSfwWwsAcuN68WVTABrdk
	 MHzDznR6y66CWZiM3YPZkU3NtntAVM9Hv5ZVIaMBAg8IRs4ZIoi/Iue0/xMe/W/zZU
	 6CJUM1oe+CoqpYi8ggypGon9PsbaJiQ0IYUNQXVrnnfgqezOdG3buUitm3hk4sEqJt
	 cOD7SNfwfeYxMX+yLzLL8MWsZ40HswnKOICa6u2GDItEPpEycMKUFYT0AaptINjGco
	 ZLUqmtk+48Lew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5675C8523A;
	Fri,  4 Dec 2026 02:41:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F78A2C7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 02:41:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 85BBB40D3C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 02:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BBs2ZkmFCa0T for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 02:41:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3CE840D27
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=bagasdotme@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fnycSsjb
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A3CE840D27
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 02:41:40 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f048476ab9so4229545ad.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 03 Dec 2026 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796352100; x=1796956900; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
 b=fnycSsjbqVujecyvfXmjQ7r/CfviTze0g5s9sp9C+TswbESlaP6BMgsPlI6amHTHsf
 PgbZjrhjTIhWSXDWLu10vLLLycXlWQ4QHJTyeAdxLACJdHky+WXqk0lQPs+W5haUAaYr
 vDz0+vB41sUmFEqIpgn7mB9bpUo7IVK73E1iY0Y8+YKCUxARbtdpVIW/VLXLg9/QgaCD
 jyex5IWfaqEhz2T3WfWPg//VTqyNEykE9+EKvBaj/k5ye8yw/fC0BrUa/PKtYe93Av2f
 +/WTJQBl6bIIqd3CCRv8r5zOp8tE3NW9MK5+0+l748ektKsze/intDGWtQbLugrmGL8Z
 eiSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796352100; x=1796956900;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
 b=XPcBqDML0Dyl7iN6NpNJ/pcKkbnz6z4PeVWHEumhB3gyAx8NDNz1piCiewmErc1Rhg
 QWG5lLBgkFzXUPhYunpXZrnaSmhR8EOBsR1Alqf7V0vQ0rxGxkHyy1mjhL8r1TfnjP4O
 csoIP78eA9thIBmuppivPTOS06pCtQCqoID10HnLltAOmuTnCIRxEqZK/bZuhP8u4qak
 fHnhNIQpp6Mej6Uk30x3DRru+wCwwMCUU+j8MOx2P9/vtgePZlhech0FAPpCKZSKPkRW
 Uf1MNAm31/wfVnpGeGiWpYrwNj886noxk/yHrITEOxmkoyZKbhUcGnlcJ1r0yvTD64Co
 nR1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFshz7Ds8DRPQY6MDEkD0v415gkbZdKdTpuuPUotn/HOj1QYEqurqal9er4M4iCoYMAvPSlVQun3/1+WJErEvw=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+Ba9Rdrk5mZqvYXxswHC1rsHc+1UqXx8FYer+Bg2NMXnLXNSY6
 G/ZMXwxL0hnopd7BhoS4LHUvJmR0EoaMPw3Dioow3ofcricPUzgJbdBz
X-Gm-Gg: AZFdTZdPLUvknUud+ZVUm5JL28YfZ5r961/z2WaxoZaf765p3uA+deCSZCSfPUhmvjS
 /DU95nli7VGlvO1rJTN8aogVd2MXHewU5mk8XT/MQhKmWOwFqUPyNBCryjCzDJl5cV/jbRaNF3r
 K7MHgYe63gr/dT4aJBQ8SDD47Y6mJh6sxHb0t0DqQpRtVIbu30bUU2WVkdSwf7eqWjN9e3XjLLW
 9D9mRdIoE7dvSoHWYrNRkOQSNf3lXp+jt3gORgD6XMzLWLk6mJqAdV5ZolLWjrzScd9oQscANzH
 J9rtboSKLO6Jd7C4NTvjbFPWk/IUujQ5d/w7CgI6xznxHdDrBkg92HaKhhsbzQay59xBw0gctAF
 kPqm8PL48AnJ3FXn6fcXaNuW7+Wu54cIaVuoOlqSIiNwgp1lVtMgjdZxyR7YCpNB1fIHMsFpMRW
 sevrAeNzaXgj0opefUahP0BwtWsZiOTCsR+5HjXYo766TVIFNiVAOhKHXtC5nhc7NXZrzfIlV9n
 oiXO+IC5aIYSDU3EJTLNzI+5M6/EmmNY4DPyNLzQmhN+WX70OtAtskEAfXPYEgBOjncXJGb1t1R
 Yu0j27ML2xw2K7kbbSuEO8RlaA==
X-Received: by 2002:a17:90a:dfcc:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b5e05533b5mr470529a91.3.1796352099684; 
 Thu, 03 Dec 2026 18:41:39 -0800 (PST)
Received: from archie.me ([210.87.74.117]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de12eb003esm513677b3a.37.2026.12.03.18.41.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 18:41:38 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
 id 037A442527D6; Fri, 04 Dec 2026 09:41:34 +0700 (WIB)
Date: Fri, 4 Dec 2026 09:41:34 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 mchehab@kernel.org, aleksander.lobakin@intel.com,
 aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
 bvanassche@acm.org, takano32@gmail.com
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
Message-ID: <axIoWDmi87DtZbq4@archie.me>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="PXx+mgj6iIx53kvi"
Content-Disposition: inline
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--PXx+mgj6iIx53kvi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 10:16:16PM +0100, Omokefe Emmanuel Onanaroghene wro=
te:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops the=
ir
> member names.
>=20
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.

Works for me, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--PXx+mgj6iIx53kvi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxIoWAAKCRD2uYlJVVFO
o85kAQCzrgWzR1Aclr/6gIbIOs0oorZ416VLiwIbjFtsvDyj9gEA3p5L3+j7JI0H
LpTecRx7t+yZbPa4iIaC33oSbDontwI=
=v2e8
-----END PGP SIGNATURE-----

--PXx+mgj6iIx53kvi--
