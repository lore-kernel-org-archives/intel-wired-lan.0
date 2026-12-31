Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1AB606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kPE6wvML;
	dkim=permerror header.d=t4t.net header.i=@t4t.net header.a=rsa-sha1 header.s=fm3 header.b=YKSTWjFf;
	dkim=permerror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha1 header.s=fm1 header.b=AHjYxyZI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A435808AE;
	Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFlRGNlUR5V7; Sat,  2 Jan 2027 14:11:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0909E80A56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899118;
	b=bcduw5mA4okxdACTwTVwsdVa3cx4whGEmlaRA14UYIKLHp9JKd25iH52mGA2ub5BzNaC
	 QPPd0VV683trjI5hvFZ4f6MNzyjfoaE/PYE+TOdMmuOSmgaR/Z7w/35lqWk/NFzOKtHHW
	 ZxaZdHr98iBbcys/UVDmkGmyqIitiYnB1JjknPte/RsiOmkpqMtLcjHKiBSEmNOz8V3AF
	 tjNzutT9QxF2QPeTMp153sYRLuNi+fPtqvnXIx0dkWwOdRIk/j0Xy3Ph+/QFBARU4mUwW
	 Pm1NbMy5h/7Dv1r3nL60y6eQcFBdSS238ZnIUK+SAOgdDrDIZaNej/WQuiQQblmiJrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:DKIM2-Signature:
	 X-DKIM2-Info:Message-Instance:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=t5hQi7eJRgSm6kXV8xfBHp9uc0Qles3NAaeOesEEkX0=;
	b=jmAFemQHmasn1SNxXrSsGjuI66WPYhTCMhpYicIaBb52ObGVd+cN+ml1kBwmyzMZ6AoG
	 1zhvn+njj8R3F6KEGS+D9ahuoUW0LaivuyZAwIkVtRRdW5ElhBejuE7l66umj8E//8+Cn
	 8Wf679OyLukVfEEbqVbTx5MZ3ctVxBxQ8WjRBxHiJraiLkthwvhkkhNNRXStnt38jopOc
	 XI+r7pQTI4qksLg3hXDv+dKFwVZvAiwnMg2J9xzzmVRxi4Fc5X6DtyWAclcBktj5QHJYH
	 Ei0L71eGe+M2GLUBoChjcdXBYvSnsPdb5BjhcBN9vOWl5W3VxO8o5TlJbj2g/XsAyQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899118;
	bh=t5hQi7eJRgSm6kXV8xfBHp9uc0Qles3NAaeOesEEkX0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kPE6wvMLucx2aFkL75xcc4F5recTwQvalQ1mtUe/UtyLk+6gBOu01pj5+tgrWnnDL
	 O83M6o1TE1S8RjSuECbKT/dW4EjJrKLTXj7fTylTDxamdbHaIJwxUdRdX3LWvNKvS2
	 YTn6/NKGA7o2fXmsno2JnWhWiXoFqE3HviRho2olPPUXpEtoUykLQ3lslJDgJFqXG0
	 M0ZlOeliDhmhsgYwV1N9aMsXijb9GTtXv/rJ81cMWjtV6cL7K6XSYsqpW4a/A6OgLm
	 vErsUiXDr/YQbnc/Xdsax6oiY1r7nKCvwnseTuUNlP4w432mtnl9eMFJS//uMdWn7A
	 tlzQaJufiAjMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0909E80A56;
	Sat,  2 Jan 2027 14:11:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CDD42F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:24:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E0BD400B7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:24:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BgfJLlb-MmcF for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 21:24:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 500E040082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=103.168.172.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=103.168.172.152;
 helo=fhigh-a1-smtp.messagingengine.com; envelope-from=ellie@t4t.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net
 header.a=rsa-sha256 header.s=fm3 header.b=YKSTWjFf; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=AHjYxyZI
Received: from fhigh-a1-smtp.messagingengine.com
 (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 500E040082
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:24:46 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 088071400194
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 16:24:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Thu, 31 Dec 2026 16:24:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
 :content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm3; t=1798752286; x=1798838686; bh=t5hQi7eJRgSm6kXV8xfBH
 p9uc0Qles3NAaeOesEEkX0=; b=YKSTWjFfuOlnsK/pxVsF6d/ooeccaQe1VF0wF
 Ch7GuRaNnwnF0PAdOdynxX5wAhYRGiq+QKMIfdfldE18QXXbRZ0V9LWpR9WEKur6
 wBgZ7ADc6yGJOOB8XVnTIR49iUfpuNEWuup5eahV2VMZWvftcJD89FYSE0+wDgCF
 5OsqTKgNOd7xUwFWIeT9QUQSRVWA7WnEcbrM3+6p2ois/rW3fVLO5FhoMRt1Iy1N
 w6xZBOTRKt8Th2J2/Q8SbGeVspXR7xqAEpheHrT1hoVjSUtAUxmT7eoEDX6uodyf
 A3R3PKtWrKu4ywawevaPKAshM9RWTRKbFM6y4f4OKxfr0QodA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798752286; x=1798838686; bh=t5hQi7eJRgSm6kXV8xfBHp9uc0Qles3NAae
 OesEEkX0=; b=AHjYxyZIsGNClOk4xXcZ8AmWrsBAOBS8IK+4+Vz+2pFJjRcknzJ
 VNRasYlmUHwJ6GIDfR4XZZMSKfbpGh6yCDUd91gQfkorzKyM+BBJiDCeP2MdkE/o
 2tPwkMC4x34Ub9+tIFvfnKsYc99uENLBmdDoccw08ylWYKa7/5T+cA9oPlzU1Vy9
 fpdGTSGc2n9i0ZrwMJMxd+/1oqOEAJ0nVNZLCL7P0FMupj/oeN4QKcY7tMeyuhjM
 YD1nDQdqg/uMRjGQytxKTDBJLQziywT2e9e/ekWw9IEFPTBoQsec5medzFcqn2db
 G+bbf3tOauEpeN78rL1dPnQ+oH4VHMEfLgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798752286; d=t4t.net; mf=PGVsbGllQHQ0dC5uZXQ+;
 rt=PGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnPg==;
 s=fm3:rsa-sha256:zNbuFkQDde7qWUAL5w/NnznC+QNR2JJUDoD7giv8bHDIyal
 pzFhsp5RIxHhlldgeIgOU8xrqUCE61MGNJQae5i8MIHKbPnUqV4TsbC33v2YRN6x
 loRa0u0s6BwqtIxU9iWkw8KXCuy67HbR5bDnc6xMQMosNy5PQpsS4CuWeqrhj+ZE
 F0kkoO+ILvLZCA5gHOWNcuOBWwfexg9H3lg3hAaWJyNbs35KVCRMXntXjrHGMfAF
 C6iVIYoMYuBRuGvv14Yl9dmY7JDYMGhXVc3UwkNq4eIW7lVizKyACNld0wgTv2M3
 HMGCb9dTJo/t5wdPWZSpejyt+7mzS7lwI30B6QQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:anKuOM9rnm0Ek+jSUqFmMvPErl9cfohym8Jv9ZUKVKI=:tZO8Wz0OPOvzIk12ewiOJkLxJ5Ex1jHvOWiFpbME/k8=;
X-ME-Sender: <xms:Hcg2ayYYbZ1m1llt0ucecL35tExRsGd2nzK0ti2didT_6O8ipW9hUQ>
 <xme:Hcg2a74Lm6cQu3NJJm6ApX_Uuz9UVh-bp5LxZ_fXmuEFMTSzOJ1WFu8XZb3gGueuI
 OZ4SrHeJtk8i7x_TkXNnC0P1GgKe4lNEHmExsQH0rpbGtECH_UAO4NB>
X-ME-Received: <xmr:Hcg2a6--otkkEatEgKTi5zjmN7McmRAkj3ErOM0y9OSjCjwdw12lEg7qsK5r7pndkSHfYyImEPdSp3u8GLZcku_Hb2pRlqCkD8DC4FM0cp7oQ7-qBA>
X-ME-Proxy-Cause: dmFkZTGOJhiB6acec1ai9L68HK5FwAxXm7M8va9+Jd7GirTPPm4DlwMygIh9niDxOozTIY
 Iwtio1kFovTXQQhtCipt3Y5kjHsIVVV4VHWHRYUQTJHtSBGegQ61GZVoxjtkjzdQd3q2Ny
 PN0ZCWDRgEs9btUWEWdEr6mb0VZ16JBrv8fFwpnzgBuqroC7qrf9eWwVgPooyaL3xfUfh0
 miDt1tuMSd2kuCqER/WqNGAxpJ4PwzxpJPQh24P4HN5gyfP4vhz4BH0tqC964bFkbzF6Bh
 cKxHO23uV+u4OK1TUcWV2yImO1Sizcsj/mU416Ivf7WnkvklWKYVTKGpngnTGjCTpi9ylh
 robWsEq+p8KXSBjR8HOG4Ia4lHy7ZbX5UOSXBkiaQEpXeNWJHxU5KcPCN6xPzZBauYM6v5
 mK06+Lwm/zw6bvHTrehwk/X0+ik/4MS/fTmCJYRsP2uJcHxgk8eZDyv7DkVLj2s4V2q/u0
 bv+GcjWYxd36K24SqAq25uXAcOBsLGK8V/fWnwXEAesmpUiqyg6i4tj5z7lYrHfWn7igOd
 luX8YViK1prrRovz7PdOdSVTljR/5guB0Y8Q/Pw4HyjY6QhKML1M8V8wjbLXvEZWDH0xRf
 bEmOC4tOWA6w3dQFQBYS/yRpCzpI5PwGnL5NSn7e2KqHBeZpTaxYSjdG0vVQ
X-ME-Proxy: <xmx:Hcg2a3a2mnpA7s2GSC3Y157ayRkZxoOdBGDR516MPmbgzDGqg5X8mA>
 <xmx:Hcg2az6XgzZ-4ujQAam_YowtvMe3JvjAFd4688DYyopEAb6vjqR0IA>
 <xmx:Hcg2a8kM1z77smgm68Yr-eFY8EckShL8fq4qk32e84DKAXdUiYvOoQ>
 <xmx:Hcg2azFV0NWATw6kFmQ0FtpacHIR5T2bGyM41aiXyCW8plhOzPfraA>
 <xmx:Hsg2a3ihuat3Sy23xBardS6MQeeV9M6Iu-mONSX5sPg_Kx0sSuWoakBs>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:24:44 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net] ice: preserve DOUBLE_VLAN_ENA in ice_lag_set_swid()
Date: Thu, 31 Dec 2026 13:24:36 -0800
Message-ID: <20261231212436.40332-1-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:46 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a secondary PF joins a LAG, ice_lag_set_swid() sends the Set Port
Parameters AQ command (0x0203) with only cmd->swid populated and
cmd->cmd_flags left as 0. Unlike swid and local_fwd_mode, cmd_flags has
no validity bit, so firmware overwrites the port flags and clears
ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA.

On hardware running in Double VLAN Mode (DVM), this silently flips the
secondary PF into Single VLAN Mode (SVM) while the primary PF remains
in DVM and hw->dvm_ena stays true. In Active-Active SR-IOV VF LAG,
VF VSIs program outer port-VLAN insertion (port_based_outer_vlan), so
VF Tx queues remaining on the primary lport exit properly tagged while
Tx queues moved to the secondary lport skip outer port-VLAN insertion
and escape untagged.

Preserve ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA in cmd->cmd_flags when
ice_is_dvm_ena() is true, matching ice_aq_set_port_params().

Tested on an E810-XXVDA2 (NVM 5.20, ice_lag DDP 1.3.2.0, switchdev +
802.3ad A/A VF LAG, Linux 6.18.71) with multi-queue VFs on a bridge
port VLAN: before this fix, VF flows hashing onto secondary-lport Tx
queues exited untagged; after this fix, all VF traffic exits tagged on
the configured port VLAN across both active ports.

Fixes: 1e0f9881ef79 ("ice: Flesh out implementation of support for SRIOV on bonded interface")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index dd0c4cf..c945812 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -1517,6 +1517,11 @@ ice_lag_set_swid(u16 primary_swid, struct ice_lag *local_lag,
 	cmd = libie_aq_raw(&desc);
 	ice_fill_dflt_direct_cmd_desc(&desc, ice_aqc_opc_set_port_params);
 
+	/* Set Port Parameters rewrites all port flags; preserve VLAN mode */
+	if (ice_is_dvm_ena(&local_lag->pf->hw))
+		cmd->cmd_flags =
+			cpu_to_le16(ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA);
+
 	cmd->swid = cpu_to_le16(ICE_AQC_PORT_SWID_VALID | swid);
 	/* If this is happening in reset context, it is possible that the
 	 * primary interface has not finished setting its SWID to SHARED
-- 
2.56.1


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
