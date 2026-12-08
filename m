Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4BE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 16:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wOYinNsL;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S2FjAlZ+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4C9E6065A;
	Tue,  8 Dec 2026 16:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OC17GELXgFZF; Tue,  8 Dec 2026 16:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F5EC606EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796746212;
	b=f/15xrY1H/Iebla5iIs0Fq5Bul0Fgd4ucoLPgjsabJ1bX+v+3HRPhOZljdeH0jIjzdnk
	 cV0WNn+9Q7PsiJywI0yvFUiKzfDTiysfw+rNckRaDniCpOGpoX6PPjbBqudwmOBJpMT9a
	 Px8CvzgJZ9gA1ll7BQ9SYOZthjXt/yQMeu4LL9D6ad/GW/qgjBe1AEMHdLR60UA47o+IY
	 hVPtqO1cksqcMi+7N+hZkLX4/hLmvvGfnhcza3rJPS+kxG1PJAyt+K7PIAiWbXOOAK/N4
	 Rpv53gcFQkmk9Ye8fwrBGz+2B2UXzIvMZfXXKOJNR9C3I3jxooWROXPFMUoHoxfFR2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796746212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	b=ZJoLLp4gAJeOVZn/tNudrBLOJubWD6zSaAOW0MAzOVjNjImkHqyUoPHJnUWawIUBl0S3
	 XrdBhY6kp4LaOw7j4Z57/T4CG03Su+2Ka3ISMZ3MwJxTi5Xou0oU/xSqwpqWC2Cmir0Pv
	 b9tu9XQQ49ITnqZGwIBtAtckgjQ1Be4ZVw8xSAOyGkhO02AY0gaJ0qVjzLItdGardd7QK
	 27DZpZObpt6c3L1kcOavo6Jtyq/ZGRxTXvl7j7Z3N5QONM1qGbQESRCF8tLEzb/kmouJQ
	 qHkcccetjF6CrlI48Q6vlJwXo5O06iJp59NrmBfyBkzdWUV2kIEPqLWf8nfGSQz6ewA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796746212;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wOYinNsLT0Kl276u5IY8JCYqKjKr1as4FOBHC/fCYbtdYk4IXgUSfJHffFMCX0RUL
	 XxDiPhsq2m2JnCBVY/nFlugn5UL1cTGS0qugGoDhaonY12uOrCO+w8F8TSnK0XkdmI
	 shE3UmEZdLfERNThqB9Zgx3z0oxR68GTVYX58fwJMJj2pTw0kGogl7l4s7/V1HzQb6
	 G/S06onQs7vDd2/yQu/fPkLUGxY9o7gkWG60FKF5hdL4HOr5auu/sqHOHoXfsc7KQV
	 alWrlIIJgdXYwpB/Uw03UcZ4tc6wxtzXbXd1D6ObPltZGAFsO8HyzzpwdJQNyJk0j9
	 0zA0gcYnRKxlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F5EC606EA;
	Tue,  8 Dec 2026 16:10:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AD66317
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 16:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 61012405BA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 16:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aP7eEWNNt9JG for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 16:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B29CF405AB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=jramaseu@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=S2FjAlZ+
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B29CF405AB
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 16:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796746209;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
 b=S2FjAlZ+VJCw2iPRgCLec3Ai9ET0OZSEokiRHecUJSSTh7P9xhpVCzhlpK1ktQ7n2upxad
 gndkHXVcvAHQY2wOed5XvNbUulB87/2PLSApZdbFynoJbNRjRvBluKOxsvcSF+vMXDsf4r
 fMcIYdhBTtIfjMCE9svzep+IKLoBgbI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-615-9_TaoonCN1ybLShdYRI4ig-1; Tue,
 8 Dec 2026 16:10:01 +0000
X-MC-Unique: 9_TaoonCN1ybLShdYRI4ig-1
X-Mimecast-MFC-AGG-ID: 9_TaoonCN1ybLShdYRI4ig_1796746200
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C23EF1920C39; Tue,  8 Dec 2026 16:09:56 +0000 (UTC)
Received: from jramaseu-thinkpadt14gen5.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A50E130003AF; Tue,  8 Dec 2026 16:09:53 +0000 (UTC)
From: Jakub Ramaseuski <jramaseu@redhat.com>
To: intel-wired-lan@lists.osuosl.org
Cc: poros@redhat.com, anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 Jakub Ramaseuski <jramaseu@redhat.com>
Subject: [PATCH iwl-next v2 1/2] ice: release the profile ID on ice_add_prof()
 error paths
Date: Tue,  8 Dec 2026 17:05:54 +0100
Message-ID: <20261208160555.1348468-2-jramaseu@redhat.com>
In-Reply-To: <20261208160555.1348468-1-jramaseu@redhat.com>
References: <20261208160555.1348468-1-jramaseu@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: SYf9CfdMafnkZ4QutL0egN4ET_StYz0CL_5enOZV62Y_1796746200
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When no profile ID matches the extraction sequence, ice_add_prof()
allocates a new one. If ice_update_fd_swap() or ice_update_prof_masking()
then fails, it returns without freeing the ID, and if allocating the
profile map entry fails, without dropping the reference it took. Either
way the profile ID, a resource of the whole device, is leaked.

Free the ID on the first two paths, and drop the reference on the third
before jumping to err_ice_add_prof.

Fixes: 31ad4e4ee1e4 ("ice: Allocate flow profile")
Fixes: 148beb612031 ("ice: Initialize Flow Director resources")
Fixes: b199dddbd399 ("ice: Support non word aligned input set field")
Signed-off-by: Jakub Ramaseuski <jramaseu@redhat.com>
---
 drivers/net/ethernet/intel/ice/ice_flex_pipe.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
index 2a054d3abd466..b7d159b3da6da 100644
--- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
+++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
@@ -3065,14 +3065,20 @@ ice_add_prof(struct ice_hw *hw, enum ice_block blk, u64 id,
 			 * during Tx.
 			 */
 			status = ice_update_fd_swap(hw, prof_id, es);
-			if (status)
+			if (status) {
+				ice_write_es(hw, blk, prof_id, NULL, false);
+				ice_free_prof_id(hw, blk, prof_id);
 				goto err_ice_add_prof;
+			}
 		} else if (blk == ICE_BLK_FD) {
 			ice_disable_fd_swap(hw, prof_id);
 		}
 		status = ice_update_prof_masking(hw, blk, prof_id, masks);
-		if (status)
+		if (status) {
+			ice_write_es(hw, blk, prof_id, NULL, false);
+			ice_free_prof_id(hw, blk, prof_id);
 			goto err_ice_add_prof;
+		}
 
 		/* and write new es */
 		ice_write_es(hw, blk, prof_id, es, symm);
@@ -3083,6 +3089,7 @@ ice_add_prof(struct ice_hw *hw, enum ice_block blk, u64 id,
 	/* add profile info */
 	prof = devm_kzalloc_obj(ice_hw_to_dev(hw), *prof);
 	if (!prof) {
+		ice_prof_dec_ref(hw, blk, prof_id);
 		status = -ENOMEM;
 		goto err_ice_add_prof;
 	}
-- 
2.56.0

