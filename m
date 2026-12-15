Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE75F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vAxkBTgZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um+5ZSJF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C44CA60D94;
	Tue, 15 Dec 2026 19:32:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MNRmhTooS01I; Tue, 15 Dec 2026 19:32:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8F8A60D99
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363131;
	b=Aq7uSXZKb1Nh3G4ZslMd1i8ZkCw5A1gv3Je2vThAzg9ro17QmEUfqoDky/FEj2UDjFqB
	 k7YrvdVPZfmKG467ATI3hL9QJGp/R110Qx/4WEfmiAtvwPWUE6Pu1Z6Ob4AWJlYjswYwj
	 ZLQe4GPNgYwYKJ+Iq9VuzVqZmITfqarcu/fsnm7qxr6rYHpz3k1oX8u968Gvy33N1unwA
	 ou6udIm+dwLe0NTKP7U6XFUj0xZAD6/GGwem93VUu/hxCxy1lOdyBRGXJRC0rvsxiiGet
	 a2rmTW02ZNfXUgPgByS32i6IzJOnfTuOK36g8g3CodPra8uHU2Rs049+01nsoD3Noyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=CsBZfGi4HB7v4vV3ZmJjRcvnGEjGgR/Cu8DzICi/CtI=;
	b=XIiRb111qTr/VSeLb+om9zvtjhr5h/+P+Im4dDnHkTu0rBJZUJNeN9aZRlaHqKW/D4+e
	 p1HcrWqENWvfIPvxat3szAEljvWGk0/0UWb6AHaPxMDx9kUUFsqCgNnK17zxBmKjpBaU5
	 Xqy1spc8dBS56zvpfp56VSqHtL5G1NwP6UZHjUYyCUbvqoYQCRsv5QkHwcAFFZbrUWJXk
	 FNgXYtMOWVnKu5JulMpjIXv0996JR2W3+o57ir0QCHGatv22qQxD3B2OOLUDCqBUuJh54
	 z2YzDztMeCiaYsYhg883a8gtMNEAu70rxoJUBfP0yHZMlG9zBb1bJ0O6MiFNDK0kYOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um+5ZSJF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363131;
	bh=CsBZfGi4HB7v4vV3ZmJjRcvnGEjGgR/Cu8DzICi/CtI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=vAxkBTgZZNt2KuvWpMm+Rlf9CU7dPf/JHQ+gRvCE6QaDvXfC0xztSN2FOqHlED1Na
	 YoA13hznuIG5a+7BNBddCBjJ7+8rZbACUEG0IdvO6EzOwY7nQWeiZWOc1H1CCSvg6/
	 Gc57soyNv8ckBzo1HSlfNjQAucM5eFwcqV0QFFaI3H9WJYcjiKFNSusrqgrzsMwKTB
	 eSOXVEkm4q7zBLXfjDrWsFyCl6Rca9ddWji/DQwP79nACbUVGfqbZ46h1tGHJ6COdk
	 BlIBZyrLMxTvXb3/TcdhlsIKNxcXaJnXrT0IQ+xXICgYlYck0RqQa//KqiRvqIKwQF
	 X8vMHCTagsRnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8F8A60D99;
	Tue, 15 Dec 2026 19:32:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B873E105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:32:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B05E560D99
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:32:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ojo2lgwEgLVa for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:32:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4D8160D94
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Um+5ZSJF
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A4D8160D94
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:32:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2F4141841;
 Tue, 15 Dec 2026 19:32:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D971F00936;
 Tue, 15 Dec 2026 19:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363126;
 bh=CsBZfGi4HB7v4vV3ZmJjRcvnGEjGgR/Cu8DzICi/CtI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Um+5ZSJF8HHmuP2DicRls9eD7NUxy8CSTp+7Sh5sJOwOaqaIWlG2fb8AfvNLR0g3B
 ttr0Pw5iM9kbyBTagqAQNJD8yPSJgVC4lQGyDgVpWkK86cTVu51vXgszJfDRWKfnp9
 TxViPiWPzV3aq6D/ycP3xk5bHQYcWVk4op2SI8pVUWecxBC7JAoCnw6PtdEHzHyGh9
 H5Y93Ea4gpLeyPxdzNl4Vodadzx63ejnnCwAVcIlwg1n2ANYK6Ad4J1eLePnsWRIVU
 HrmOEs4qmRseEGIxvKlVrOt0C5znsP4nJQa+K6eDpdbcPiOUykRTW+9jIaaptCZS7V
 dYX14buq//W6A==
Message-ID: <sashiko-outbox-271340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 09/13] ice: create ACL entry
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-10-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-10-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:32:06 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_flow_acl_set_xtrct_seq() clobbers shared ACL HW
  profile slots
--

commit 95b0a5e1230d16f341d1c507d3ff40d337791910
Author: Real Valiquette <real.valiquette@intel.com>

ice: create ACL entry

This commit adds software formatting for ACL flow entries and actions, along
with AdminQ helpers to query and program the ACL profile extraction sequenc=
e.

> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethe=
rnet/intel/ice/ice_flow.c
> index cd7b9f3eb2326..85cc3f6b2646e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c

[ ... ]

> @@ -1724,6 +1839,101 @@ ice_flow_rem_prof_sync(struct ice_hw *hw, enum ic=
e_block blk,

[ ... ]

> +static int ice_flow_acl_set_xtrct_seq(struct ice_hw *hw,
> +				      struct ice_flow_prof *prof)
> +{
> +	struct ice_aqc_acl_prof_generic_frmt buf =3D {};
> +	struct ice_flow_fld_info *info;
> +	u8 prof_id =3D 0;
> +	int err;
> +
> +	err =3D ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
> +	if (err)
> +		return err;
> +
> +	/* ACL HW profile IDs are allocated as dedicated resources, so this
> +	 * PF is the only legitimate user of prof_id. Any other PF's scenario
> +	 * slot still set in the profile is stale (e.g. left behind when that
> +	 * PF was reset and FW released the ID) and the extraction sequence
> +	 * may describe that PF's old layout, so always program this
> +	 * profile's extraction sequence and invalidate all other slots.
> +	 * Hold the change lock so this does not interleave with a sibling
> +	 * PF's query-modify-program of the same device-wide table entry.
> +	 */

[ ... ]

> +	memset(&buf.pf_scenario_num[0], ICE_ACL_INVALID_SCEN,
> +	       ICE_AQC_ACL_PROF_PF_SCEN_NUM_ELEMS);
> +
> +	/* Update the current PF */
> +	buf.pf_scenario_num[hw->pf_id] =3D (u8)prof->cfg.scen->id;
> +	err =3D ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);

[Severity: Medium]
Can this clobber sibling PFs' scenario slots in the device-wide ACL profile
table?

ice_add_prof() calls ice_find_prof_id_with_mask() before falling back to
ice_alloc_prof_id(), and ice_find_prof_id_with_mask() only excludes
ICE_BLK_FD, not ICE_BLK_ACL.  When the loaded DDP package populates
hw->blk[ICE_BLK_ACL].es.t from ICE_SID_FLD_VEC_ACL with a matching field
vector, ice_find_prof_id_with_mask() reuses that shared profile ID instead =
of
allocating a dedicated one.  A second PF calling ice_flow_acl_set_xtrct_seq=
()
then overwrites all other PFs' pf_scenario_num[] slots with
ICE_ACL_INVALID_SCEN, breaking active ACL filters on sibling PFs.

On teardown, ice_flow_rem_prof_sync() also calls ice_flow_acl_disassoc_scen=
()
before ice_rem_prof() checks ref_count, and when ref_count drops to zero on=
 a
DDP-reused profile, ice_prof_dec_ref() calls ice_free_prof_id() on a profile
ID that was never allocated via ice_alloc_prof_id().

Should ice_find_prof_id_with_mask() exclude ICE_BLK_ACL as well so ACL
hardware profile IDs are always allocated as dedicated resources?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D9
